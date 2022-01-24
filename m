From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pdfstudio: merge with package pdfstudioviewer
Date: Mon, 24 Jan 2022 22:33:29 +0000
Message-ID: <156274.rc791205592@nixpkgs.nixlore.dev>
In-Reply-To: <156274.patch.44dc7f94f58c@nixpkgs.nixlore.dev>
References: <156274@nixpkgs.nixlore.dev> <156274.patch.44dc7f94f58c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156274#discussion_r791205592
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/common.nix b/pkgs/applications/misc/pdfstudio/common.nix
> @@ -0,0 +1,100 @@
> [...]
> +        mimeType = "application/pdf";
> +        categories = "Office";
> +        type = "Application";
> +        terminal = false;
> +      })
> +    ];
> +
> +    unpackPhase = "dpkg-deb -x $src .";

This way, the `preUnpack` and `postUnpack` hooks are ran automatically. These realistically wont contain much, but we might as well.
```suggestion
    unpackCmd = "dpkg-deb -x $src ./${pname}-${version}";
```
The directory it extracts to gets logged a few times, hence the directory name.
