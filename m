From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dupeguru: Fix build
Date: Tue, 29 Sep 2020 12:53:04 +0000
Message-ID: <99076.rc496691285@nixpkgs.nixlore.dev>
In-Reply-To: <99076.patch.9ecd266e92b8@nixpkgs.nixlore.dev>
References: <99076@nixpkgs.nixlore.dev> <99076.patch.9ecd266e92b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99076#discussion_r496691285
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dupeguru/default.nix b/pkgs/applications/misc/dupeguru/default.nix
> @@ -14,6 +14,12 @@ python3Packages.buildPythonApplication rec {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [(fetchpatch {
> +    name = "remove-m-from-so-var.patch";
> +    url = "https://github.com/arsenetar/dupeguru/commit/bd0f53bcbe463c48fe141b73af13542da36d82ba.patch";
> +    sha256 = "07iisz8kcr7v8lb21inzj1avlpfhh9k8wcivbd33w49cr3mmnr26";
> +  })];

preferred style, looks better with many patches
```suggestion
  patches = [
    (fetchpatch {
      name = "remove-m-from-so-var.patch";
      url = "https://github.com/arsenetar/dupeguru/commit/bd0f53bcbe463c48fe141b73af13542da36d82ba.patch";
      sha256 = "07iisz8kcr7v8lb21inzj1avlpfhh9k8wcivbd33w49cr3mmnr26";
    })
  ];
```
