From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 12 Jan 2026 08:33:50 +0000
Message-ID: <216245.rc2681277576@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.6f3c7db34650@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.6f3c7db34650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2681277576
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-enable-ir-emitter/package.nix b/pkgs/by-name/li/linux-enable-ir-emitter/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  mesonFlags = lib.lists.flatten [
> +    (lib.attrsets.mapAttrsToList lib.strings.mesonOption {
> +      "config_dir" = "/var/lib";
> +      "localstatedir" = "/var";
> +    })
> +    (lib.attrsets.mapAttrsToList lib.strings.mesonBool {
> +      "create_config_dir" = false;
> +      "create_log_dir" = false;

Nit:

```suggestion
      config_dir = "/var/lib";
      localstatedir = "/var";
    })
    (lib.attrsets.mapAttrsToList lib.strings.mesonBool {
      create_config_dir = false;
      create_log_dir = false;
```
