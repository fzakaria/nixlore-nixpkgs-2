From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Wed, 16 Aug 2023 08:39:55 +0000
Message-ID: <249297.rc1295571702@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1294788860@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1294788860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1295571702
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdf2docx/default.nix b/pkgs/development/python-modules/pdf2docx/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    rev = "d792b312c18870bad8c16f7cbac3e48dd4683abc";
> +    sha256 = "mJo7++JF/NEPI4/g/+8+UpXAR/pPgmr2Mlaaj79kRNQ=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace 'opencv-python>=4.5' ""
> +  '';

There's some inconsistencies with the versioning in pdf2docx. The tag on GitHub is `v0.5.6`, but the unpacked archive is placed at `0.5.6a1`:

```txt
> /build/source/dist /build/source
> Unpacking to: unpacked/pdf2docx-0.5.6a1...OK
> sed: can't read unpacked/pdf2docx-0.5.6/pdf2docx-0.5.6.dist-info/METADATA: No such file or directory
```

If I change `version` to `0.5.6a1`, then `src.rev = "v${version}"` no longer works.
