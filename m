From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Wed, 01 Jun 2022 15:38:47 +0000
Message-ID: <120479.rc886955936@nixpkgs.nixlore.dev>
In-Reply-To: <120479.rc886916899@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.rc886916899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r886955936
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim/default.nix b/pkgs/applications/video/manim/default.nix
> @@ -1,64 +1,134 @@
> [...]
> -      ${file}/bin/file videos/example_scenes/480p15/$scene.mp4 \
> -        | tee | grep -F "ISO Media, MP4 Base Media v1 [ISO 14496-12:2003]"
> -    done
> -  '';
>  
> -  disabled = pythonOlder "3.7";
> +  checkInputs = [
> +    python3.pkgs.pytest-cov

What @SuperSandro2000 means is that we're not interested in testing coverage, so this dependency should be patched out, e.g. with the next update.
