From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.gio-qt: enable build docs
Date: Fri, 27 Jan 2023 17:19:31 +0000
Message-ID: <212979.rc1089223704@nixpkgs.nixlore.dev>
In-Reply-To: <212979.patch.903afe066d7f@nixpkgs.nixlore.dev>
References: <212979@nixpkgs.nixlore.dev> <212979.patch.903afe066d7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212979#discussion_r1089223704
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/library/gio-qt/default.nix b/pkgs/desktops/deepin/library/gio-qt/default.nix
> @@ -20,15 +22,23 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-dlY1CTlXywgGZUonBBe3cDwx8h2xXrPY6Ft/D59nlug=";
>    };
>  
> -  nativeBuildInputs = [ cmake pkg-config wrapQtAppsHook ];
> +  patchPhase = ''

```suggestion
  postPatch = ''
```

phases shouldn't be overriden

also move this to under build inputs
