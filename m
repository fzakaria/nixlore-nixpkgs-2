From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Fri, 19 Aug 2022 14:10:33 +0000
Message-ID: <181821.rc950231193@nixpkgs.nixlore.dev>
In-Reply-To: <181821.patch.bff379e9ed90@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.patch.bff379e9ed90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r950231193
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -1,33 +1,40 @@
> [...]
>    checkInputs = with python3Packages; [ cram ];
>  
> -  cmakeFlags = [ "-DCTESTS=ON" ];
>    doCheck = true;
> -  checkTarget = "criterion_tests test";
> +  checkTarget = "test";
> +
> +  preConfigure = ''

```suggestion
  postPatch = ''
```
