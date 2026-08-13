From: "MalteHei" <MalteHei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo nixos-rebuild edit` doesn't use default editor
Date: Thu, 13 Aug 2026 09:57:47 +0000
Message-ID: <232558.c5278810253@nixpkgs.nixlore.dev>
In-Reply-To: <232558@nixpkgs.nixlore.dev>
References: <232558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232558#issuecomment-5278810253
X-GitHub-Login: MalteHei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not in `nixos-rebuild edit`, but rather `sudo` not preserving env vars set via `environment.variables`.

The flag `-E` (`--preserve-env`) can be used to keep the `EDITOR` variable:

```
$ env | grep EDITOR
EDITOR=nvim

$ sudo env | grep EDITOR

$ sudo -E env | grep EDITOR
EDITOR=nvim
```

Note that `--preserve-env` preserves ALL env vars. `--preserve-env=EDITOR,VISUAL` can be used to only preserve those vars.
