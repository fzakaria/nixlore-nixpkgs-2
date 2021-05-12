From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-inform7: init at unstable-2021-04-06
Date: Wed, 12 May 2021 21:10:37 +0000
Message-ID: <122642.rc631404560@nixpkgs.nixlore.dev>
In-Reply-To: <122642.patch.9172a9d3b6d9@nixpkgs.nixlore.dev>
References: <122642@nixpkgs.nixlore.dev> <122642.patch.9172a9d3b6d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122642#discussion_r631404560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-inform7/default.nix b/pkgs/applications/editors/gnome-inform7/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    ratify
> +    chimara
> +  ];
> +  preConfigure = ''
> +    cp ${inform7}/libexec/ni ./src/ni
> +    patchShebangs build-aux/*
> +    patchShebangs src/generate-resource-xml.py
> +    patchShebangs src/generate-resource-xml.sh

```suggestion
    patchShebangs build-aux/* src/generate-resource-xml.{py,sh}
```
