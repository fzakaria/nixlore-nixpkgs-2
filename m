From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ranger: Add clipboard managers as runtime deps
Date: Wed, 13 Oct 2021 08:43:10 +0000
Message-ID: <141466.rc727835858@nixpkgs.nixlore.dev>
In-Reply-To: <141466.patch.0c839866a09b@nixpkgs.nixlore.dev>
References: <141466@nixpkgs.nixlore.dev> <141466.patch.0c839866a09b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141466#discussion_r727835858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ranger/default.nix b/pkgs/applications/misc/ranger/default.nix
> @@ -15,7 +15,7 @@ python3Packages.buildPythonApplication rec {
>    LC_ALL = "en_US.UTF-8";
>  
>    checkInputs = with python3Packages; [ pytestCheckHook ];
> -  propagatedBuildInputs = [ file ]
> +  propagatedBuildInputs = [ file xclip wl-clipboard ]
>      ++ lib.optionals (imagePreviewSupport) [ python3Packages.pillow ];

```suggestion
    ++ lib.optionals imagePreviewSupport [ python3Packages.pillow ];
```
