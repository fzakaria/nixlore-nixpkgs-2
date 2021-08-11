From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio, libcef: support aarch64
Date: Wed, 11 Aug 2021 09:16:38 +0000
Message-ID: <133428.rc686651391@nixpkgs.nixlore.dev>
In-Reply-To: <133428.patch.46f439187315@nixpkgs.nixlore.dev>
References: <133428@nixpkgs.nixlore.dev> <133428.patch.46f439187315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133428#discussion_r686651391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
> @@ -61,7 +64,13 @@ in mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ addOpenGLRunpath cmake pkg-config ];
> +  nativeBuildInputs = [
> +    addOpenGLRunpath
> +    cmake
> +    pkg-config
> +    makeWrapper
> +  ]
> +  ++ optional scriptingSupport swig;

```suggestion
  ] ++ optional scriptingSupport swig;
```
