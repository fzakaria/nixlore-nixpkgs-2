From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos: systemd: split module up into multiple files
Date: Sun, 20 Mar 2022 13:45:05 +0000
Message-ID: <164016.rc830619102@nixpkgs.nixlore.dev>
In-Reply-To: <164016.patch.92af44e04df3@nixpkgs.nixlore.dev>
References: <164016@nixpkgs.nixlore.dev> <164016.patch.92af44e04df3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164016#discussion_r830619102
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
> @@ -0,0 +1,58 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.systemd.coredump;
> +  systemd = config.systemd.package;
> +in {
> +  options = {
> +    systemd.coredump.enable = mkOption {

```suggestion
  options.systemd.coredump = {
    enable = mkOption {
```
