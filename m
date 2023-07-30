From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Sun, 30 Jul 2023 16:17:24 +0000
Message-ID: <246115.rc1278587896@nixpkgs.nixlore.dev>
In-Reply-To: <246115.patch.3530342dccf3@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.patch.3530342dccf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1278587896
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/default.nix b/pkgs/pkgs-lib/formats/libconfig/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +    generate = name: value:
> +      pkgs.runCommandLocal name
> +        {
> +          json = builtins.toJSON value;
> +          passAsFile = [ "json" ];
> +        } ''
> +        cat $jsonPath | ${generator}/bin/libconfig-generator > "$out"

```suggestion
        < $jsonPath ${generator}/bin/libconfig-generator > "$out"
```
