From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 23 Sep 2022 21:55:44 +0000
Message-ID: <177272.rc979087095@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979087095
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -267,6 +362,15 @@ let
>      unfree = bool;
>      unsupported = bool;
>      insecure = bool;
> +    issues = listOf (submodule {
> +      options = {
> +        message = lib.mkOption { type = str; };
> +        kind = lib.mkOption { type = str; };
> +        date = lib.mkOption { type = str; };

```suggestion
        date = lib.mkOption { type = (strMatching "[0-9]{4}-[0-9]{2}-{0-9]{2}") // { description = "YYYY-MM-DD (ISO8601 date format)"; };  };
```

lib.types.date when
