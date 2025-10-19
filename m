From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Sun, 19 Oct 2025 13:20:55 +0000
Message-ID: <158513.rc2443310591@nixpkgs.nixlore.dev>
In-Reply-To: <158513.rc2443308902@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev> <158513.rc2443308902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#discussion_r2443310591
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pwquality/pwquality-conf-format.nix b/nixos/modules/security/pwquality/pwquality-conf-format.nix
> @@ -0,0 +1,274 @@
> [...]
> +  };
> +
> +  generate =
> +    settings:
> +    (lib.concatMapStrings (x: x + "\n") (
> +      lib.mapAttrsToList (
> +        name: value:
> +        if (builtins.typeOf value) == "bool" then name else "${name} = ${builtins.toString value}"

Alternatively or in addition, a unit test would make this easier to work with.
