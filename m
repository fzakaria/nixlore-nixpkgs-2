From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: himalaya: notmuch-backend not built despite feature set true
Date: Wed, 31 May 2023 10:56:22 +0000
Message-ID: <234604.c1569970406@nixpkgs.nixlore.dev>
In-Reply-To: <234604@nixpkgs.nixlore.dev>
References: <234604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234604#issuecomment-1569970406
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is more complex than I thought. It looks like there are multiple issues:

## Notmuch database path expansion

The notmuch database path was not expanded correctly (~, env vars), which I fixed on master.

## .notmuch folder

Let's say you have a Maildir++ folder: `~/Mail` where the inbox is at the root level (cur folder) and other folders are Maildir++ folders (starting with a dot):

```
├── .Archives
│   ├── cur
│   ├── new
│   └── tmp
├── cur
├── .Drafts
│   ├── cur
│   ├── new
│   └── tmp
├── .Junk
│   ├── cur
│   ├── new
│   └── tmp
├── new
├── .Notes
│   ├── cur
│   ├── new
│   └── tmp
├── .notmuch
│   └── xapian
├── .Sent
│   ├── cur
│   ├── new
│   └── tmp
├── tmp
└── .Trash
    ├── cur
    ├── new
    └── tmp
```

and that you configure notmuch this way:

```conf
[database]
path=~/Mail
```

Notmuch creates a `.notmuch` folder at the given path. The problem is that this folder is considered a Maildir++ folder, which leads to sync errors. I also fixed this issue on master by discarding the `.notmuch` folder.

## Empty result

At this point (with the same maildir structure mentioned earlier), `himalaya list` returned an empty table for me also. The reason is that, behind the scene, the notmuch backend uses the `-f|--folder` as a notmuch search `folder:` attribute. So: in order to list emails from my inbox, I need to give an empty string so it refers to the current directory: `himalaya list -f ""`. To list emails from my trash folder (`.Trash`): `himalaya list -f .Trash`.

I see that you are using mbsync, and if I remember well mbsync does not respect the Maildir++ standard. Mailboxes are just regular folders (not starting by dot), even the inbox. So technically you could try `himalaya list -f Inbox`. Let me know. Feel free to open a dedicated issue by sending an email at [~soywod/pimalaya@todo.sr.ht](mailto:~soywod/pimalaya@todo.sr.ht).

## Nixpkgs derivation

I was able to enable the notmuch backend using the REPL:

```bash
$ cd ~/code/nixpkgs
$ nix repl
```

```
nix-repl> :l .
Added 19227 variables.

nix-repl> :b himalaya.override { withNotmuchBackend = true; }

This derivation produced the following outputs:
  out -> /nix/store/in5hfbxiribn8vv1wfp9xlm9plgdvl5v-himalaya-0.7.3
```

So it should work from your configuration:

```nix
let himalaya = pkgs.himalaya.override { withNotmuchBackend = true; };
```

## Home manager

> Could notmuch be added if both mbsync and notmuch are enabled for a given account?

I would say that checking notmuch is enough, since you do not necessary use mbsync with notmuch (you could use OfflineIMAP, or himalaya sync).

---

Issues are not directly related to nixpkgs. CLI-related issues will be resolved for the next release (because fixes are already on master), and home manager already have an open issue for supporting notmuch, so I guess we can close the issue?
