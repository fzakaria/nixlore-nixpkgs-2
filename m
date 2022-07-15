From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cimgui: init at 1.87
Date: Fri, 15 Jul 2022 21:34:15 +0000
Message-ID: <181578.rc922531090@nixpkgs.nixlore.dev>
In-Reply-To: <181578.rc922304703@nixpkgs.nixlore.dev>
References: <181578@nixpkgs.nixlore.dev> <181578.rc922304703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181578#discussion_r922531090
X-GitHub-Login: xavierzwirtz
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

It felt strange to not have the imgui and cimgui packages in lockstep. I can remove the coupling if desired?
