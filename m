From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID wrappers die when executed with NO_NEW_PRIVS
Date: Sat, 10 Oct 2020 23:45:22 +0000
Message-ID: <98863.c706626650@nixpkgs.nixlore.dev>
In-Reply-To: <98863@nixpkgs.nixlore.dev>
References: <98863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98863#issuecomment-706626650
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got surprised by this while trying out bubblewrap for the first time. To confirm, it dies on the same assertion:

```console
$ bwrap --dev-bind / / sudo echo foo
sudo: /nix/store/v6l2sacryfr88yqq0pq7sia8wfgm9q31-wrapper.c:203: main: Assertion `!(st.st_mode & S_ISUID) || (st.st_uid == geteuid())' failed.
```
