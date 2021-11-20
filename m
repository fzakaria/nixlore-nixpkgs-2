From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Sat, 20 Nov 2021 19:51:30 +0000
Message-ID: <144306.rc753708181@nixpkgs.nixlore.dev>
In-Reply-To: <144306.patch.f328da45aeb0@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev> <144306.patch.f328da45aeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#discussion_r753708181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/findimagedupes/default.nix b/pkgs/development/perl-modules/findimagedupes/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  propagatedBuildInputs = with perlPackages; [ perl ];
> +
> +  buildInputs = (with perlPackages; [
> +    DBFile
> +    FileMimeInfo
> +    FileBaseDir
> +    GraphicsMagick
> +  ]);

```suggestion
  buildInputs = with perlPackages; [
    DBFile
    FileMimeInfo
    FileBaseDir
    GraphicsMagick
  ];
```

those are optional and only required when adding two lists.
