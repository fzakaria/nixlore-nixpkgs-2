From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dotd: add option to emulate behavior of .d folders
Date: Mon, 31 Oct 2022 22:55:22 +0000
Message-ID: <198317.rc1009938690@nixpkgs.nixlore.dev>
In-Reply-To: <198317.patch.60c696e31b14@nixpkgs.nixlore.dev>
References: <198317@nixpkgs.nixlore.dev> <198317.patch.60c696e31b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198317#discussion_r1009938690
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/dotd.nix b/nixos/modules/config/dotd.nix
> @@ -0,0 +1,66 @@
> [...]
> +      dotdKeys = builtins.attrNames cfg;
> +  in mkMerge  (builtins.map (key: let
> +      item = cfg.${key};
> +      normalizedKey = escapeSystemdPath key;
> +    in {
> +      tmpfiles.rules = [
> +        "p+ \"${key}\" 0644 root root" # recreate the named pipe
> +        "d \"${key}.d\" 0755 root root" # create the .d folder but don't clean it periodically

Like I said before, why the directory needs to have a `.d`? It is not like `.d` has a special meaning in *nix.
