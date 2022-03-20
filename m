From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests: add integration tests for terminal emulators
Date: Sun, 20 Mar 2022 03:33:18 +0000
Message-ID: <103733.rc830553944@nixpkgs.nixlore.dev>
In-Reply-To: <103733.patch.694862304bf1@nixpkgs.nixlore.dev>
References: <103733@nixpkgs.nixlore.dev> <103733.patch.694862304bf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103733#discussion_r830553944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/wrapper.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/wrapper.nix
> @@ -52,6 +53,8 @@ let
>          '';
>  
>          passthru.plugins = plugins;
> +
> +        passthru.tests.test = nixosTests.terminal-emulators.urxvt;

```suggestion
        passthru = {
          plugins = plugins;
          tests.test = nixosTests.terminal-emulators.urxvt;
        };
```
