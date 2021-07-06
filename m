From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdl: patch bug
Date: Tue, 06 Jul 2021 18:48:54 +0000
Message-ID: <129470.rc664799642@nixpkgs.nixlore.dev>
In-Reply-To: <129470.patch.2327acd1d037@nixpkgs.nixlore.dev>
References: <129470@nixpkgs.nixlore.dev> <129470.patch.2327acd1d037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129470#discussion_r664799642
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ytmdl/default.nix b/pkgs/tools/misc/ytmdl/default.nix
> @@ -15,6 +16,15 @@ python3.pkgs.buildPythonApplication rec {
>      sha256 = "1jpd5zhqg2m9vjjjw4mgzb594q1v1pq1yl65py6kw42bq9w5yl5p";
>    };
>  
> +  patches = [
> +    # Fixes ytmdl#188 and is only needed until the next major release after 2021.06.26
> +    (fetchpatch {
> +      url = "https://github.com/deepjyoti30/ytmdl/compare/2021.06.26...37ba821d9692249c1fa563505cf60bd11b8e209e.patch";

Please use this syntax, so it is obvious you are applying a single commit
```suggestion
      url = "https://github.com/deepjyoti30/ytmdl/commit/37ba821d9692249c1fa563505cf60bd11b8e209e.patch";
```
