From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Mon, 18 Sep 2023 14:42:12 +0000
Message-ID: <246115.rc1328837735@nixpkgs.nixlore.dev>
In-Reply-To: <246115.patch.18ca8b21e291@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev> <246115.patch.18ca8b21e291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#discussion_r1328837735
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/default.nix b/pkgs/pkgs-lib/formats/libconfig/test/comprehensive/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +        1234
> +      ];
> +      list_of_weird_types = [
> +        3.141592654
> +        9223372036854775807
> +        (libconfig.lib.mkHex "0x1FC3")
> +        (libconfig.lib.mkOctal "0027")
> +        (libconfig.lib.mkFloat "1.2E-32")

I'd kind of expected it to be verbatim, but that's ok. What happens if it's also a valid int? That should produce something like `1.0` or `1.` I guess?

```suggestion
        (libconfig.lib.mkFloat "1.2E-32")
        (libconfig.lib.mkFloat "1")
```
