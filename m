From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Fri, 27 Oct 2023 21:48:12 +0000
Message-ID: <158513.rc1375072405@nixpkgs.nixlore.dev>
In-Reply-To: <158513.r1702556000@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.r1702556000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r1375072405
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam_pwquality.nix b/nixos/modules/security/pam_pwquality.nix
> @@ -0,0 +1,289 @@
> [...]
> +    environment.systemPackages = [ pkgs.libpwquality ];
> +    environment.etc."security/pwquality.conf".source =
> +      pkgs.writeText
> +        "pwquality.conf"
> +        (lib.concatMapStrings
> +          (x: x + "\n")
> +          (lib.mapAttrsToList
> +            (name: value: if (builtins.typeOf value) == "bool" then name else "${name} = ${builtins.toString value}")

This might not work for `badwords`, which should be a space-separated list.
