From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-container: fix `nixpkgs` container options being ignored
Date: Wed, 13 Jan 2021 23:11:33 +0000
Message-ID: <106767.c759816764@nixpkgs.nixlore.dev>
In-Reply-To: <106767@nixpkgs.nixlore.dev>
References: <106767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106767#issuecomment-759816764
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj, I don't think it's worth to wait for Infinisil's fixed PR.
Even when submodule assertions are supported, `mkRemovedOptionModule` will only show a confusing module-relative option path, instead of the full path.
Concretely, it will show
```
error: The option definition `pkgs' in `myconfig.nix' no longer has any effect; please remove it.
```
instead of
```
error: The option definition `containers.test.pkgs' in `myconfig.nix' no longer has any effect; please remove it.
```
The above is the error msg output by the current code.
