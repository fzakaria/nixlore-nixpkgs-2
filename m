From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pywb: Init at 2.7.4
Date: Tue, 26 Sep 2023 10:34:50 +0000
Message-ID: <189950.rc1337001676@nixpkgs.nixlore.dev>
In-Reply-To: <189950.patch.bfc07f6a1e22@nixpkgs.nixlore.dev>
References: <189950@nixpkgs.nixlore.dev> <189950.patch.bfc07f6a1e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189950#discussion_r1337001676
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12054,6 +12054,8 @@ with pkgs;
>  
>    pywal = with python3Packages; toPythonApplication pywal;
>  
> +  pywb = callPackage ../tools/misc/pywb {};

```suggestion
  pywb = python3.pkgs.callPackage ../tools/misc/pywb {};
```

Please also avoid using `with python3.pkgs;` inside the derivation as it is considered an anti-pattern. Use the function arguments at the top of the derivation file instead. This makes the derivation more overridable
