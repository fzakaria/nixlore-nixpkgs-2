From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urlwatch: add dependencies
Date: Thu, 13 Jul 2023 12:41:07 +0000
Message-ID: <234318.rc1262502120@nixpkgs.nixlore.dev>
In-Reply-To: <234318.patch.885e601e67f6@nixpkgs.nixlore.dev>
References: <234318@nixpkgs.nixlore.dev> <234318.patch.885e601e67f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234318#discussion_r1262502120
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/urlwatch/default.nix b/pkgs/tools/networking/urlwatch/default.nix
> @@ -1,6 +1,7 @@
>  { lib
>  , fetchFromGitHub
>  , python3Packages
> +, tesseract

I think all these deps should be optional and disabled by default. For example, the standard tesseract takes up 1 gb
```fish
> nix path-info -Sh self#tesseract
/nix/store/hxnjj8wnyhk22x3iqzjzsngza3jrx1ys-tesseract-5.3.1	   1.0G
```

https://urlwatch.readthedocs.io/en/latest/dependencies.html
