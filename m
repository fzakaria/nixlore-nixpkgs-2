From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Sun, 14 Feb 2021 21:11:42 +0000
Message-ID: <110615.rc575865197@nixpkgs.nixlore.dev>
In-Reply-To: <110615.patch.b9b9fff6d665@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev> <110615.patch.b9b9fff6d665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#discussion_r575865197
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -36,111 +39,117 @@ let
> [...]
> +    postInstall = ''
> +      moveToOutput "share/systemd/user/pipewire-pulse.*" "$pulse"
> +      moveToOutput "lib/systemd/user/pipewire-pulse.*" "$pulse"
> +      moveToOutput "bin/pipewire-pulse" "$pulse"
> +      moveToOutput "bin/pipewire-media-session" "$mediaSession"
> +    '';
> +
> +    passthru = {

```suggestion
    passthru.tests = {
```
fixes the `installed-tests` evaluation error for me.
