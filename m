From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olive-editor: 1.2 -> 2023-03-20
Date: Fri, 24 Mar 2023 09:38:38 +0000
Message-ID: <222710.rc1147326465@nixpkgs.nixlore.dev>
In-Reply-To: <222710.patch.b5519d6089ea@nixpkgs.nixlore.dev>
References: <222710@nixpkgs.nixlore.dev> <222710.patch.b5519d6089ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222710#discussion_r1147326465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
> @@ -1,34 +1,69 @@
> [...]
> -  patches = [
> -    ./q-painter-path.patch
> +  cmakeFlags = [
> +    "-DBUILD_QT6=1"
>    ];
>  
> +  # https://github.com/olive-editor/olive/issues/2200
> +  patchPhase = ''

This should be postPatch
