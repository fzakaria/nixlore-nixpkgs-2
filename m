From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cimgui: init at 1.87
Date: Fri, 15 Jul 2022 16:00:35 +0000
Message-ID: <181578.rc922304703@nixpkgs.nixlore.dev>
In-Reply-To: <181578.patch.4bf540addac6@nixpkgs.nixlore.dev>
References: <181578@nixpkgs.nixlore.dev> <181578.patch.4bf540addac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181578#discussion_r922304703
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/imgui/cimgui.nix b/pkgs/development/libraries/imgui/cimgui.nix
> @@ -0,0 +1,46 @@
> [...]
> +    fetchSubmodules = false;
> +  };
> +
> +  patchPhase = ''
> +    rm cimgui.cpp
> +    rm cimgui.h
> +    rm -rf generator/output
> +    cp -r ${callPackage ./src.nix {}}/. imgui

Why not just use `fetchSubmodules` or the [imgui](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/imgui/default.nix) package directly?
