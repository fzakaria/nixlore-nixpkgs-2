From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: allow static linking by moving wrapGAppsHook to nativeBuildInputs
Date: Fri, 18 Feb 2022 12:48:18 +0000
Message-ID: <160617.rc809968536@nixpkgs.nixlore.dev>
In-Reply-To: <160617.patch.879dc38a1c8d@nixpkgs.nixlore.dev>
References: <160617@nixpkgs.nixlore.dev> <160617.patch.879dc38a1c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160617#discussion_r809968536
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/default.nix b/pkgs/applications/science/logic/coq/default.nix
> @@ -130,11 +130,13 @@ self = stdenv.mkDerivation {
>  
>    nativeBuildInputs = [ pkg-config ]
>      ++ optional buildIde copyDesktopItems
> +    ++ optionals buildIde
> +      (if versionAtLeast "8.10" then [ wrapGAppsHook ] else [])

```suggestion
    ++ optional (buildIde && versionAtLeast "8.10") wrapGAppsHook
```
