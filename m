From: "b12f" <b12f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gpg path of pinentry listed by nixos is not installed ...
Date: Mon, 29 Mar 2021 13:20:12 +0000
Message-ID: <97861.c809371253@nixpkgs.nixlore.dev>
In-Reply-To: <97861@nixpkgs.nixlore.dev>
References: <97861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97861#issuecomment-809371253
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found something:

```
$ systemctl --user status gpg-agent --no-pager -l
...
Mar 29 15:00:41 chocolatebar systemd[2027]: Started GnuPG cryptographic agent and passphrase cache.
Mar 29 15:00:41 chocolatebar gpg-agent[4464]: gpg-agent (GnuPG) 2.2.27 starting in supervised mode.
Mar 29 15:00:41 chocolatebar gpg-agent[4464]: using fd 3 for std socket (/run/user/1001/gnupg/S.gpg-agent)
Mar 29 15:00:41 chocolatebar gpg-agent[4464]: listening on: std=3 extra=-1 browser=-1 ssh=-1
Mar 29 15:00:43 chocolatebar gpg-agent[4464]: SIGHUP received - re-reading configuration and flushing cache
Mar 29 15:00:47 chocolatebar gpg-agent[4464]: can't connect to the PIN entry module '/nix/store/kzfhylbfxcil8il8arpzan6s4mmp6mpg-gnupg-2.2.27/bin/pinentry': IPC connect call failed
Mar 29 15:00:47 chocolatebar gpg-agent[4464]: command 'IMPORT_KEY' failed: No pinentry
```

So I arrived here: https://github.com/NixOS/nixpkgs/issues/73332#issuecomment-556004896

And tried the `gpg-connect-agent /bye`, which seems to have done the trick for now.

`--homedir` still breaks though. If I want to export keys from an external store it starts a `gpg-agent` with `--homedir` set, but not `--pinentry-program`: 

```
$ gpg --homedir . --export-secret-keys 4332E0D02B214D31376C366E4406E80E13CD656C
gpg: key BD9F87BF158EDEA293AB528F3AEE58969033FB87: error receiving key from agent: No pinentry - skipped
gpg: key 61FA198546C858E232071D1FA67B30973D9536CA: error receiving key from agent: No pinentry - skipped
gpg: WARNING: nothing exported
$ ps -ef | grep gpg
ben      13021  2027  0 15:16 ?        00:00:00 /nix/store/kzfhylbfxcil8il8arpzan6s4mmp6mpg-gnupg-2.2.27/bin/gpg-agent --supervised --pinentry-program /nix/store/v5a4psggkiwjlvssqikap54ag90q83lr-pinentry-1.1.0-gnome3/bin/pinentry
ben      13237     1  0 15:17 ?        00:00:00 gpg-agent --homedir /home/ben/Downloads/gnupg --use-standard-socket --daemon
```
