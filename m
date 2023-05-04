From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivictpp: init at 0.3.1
Date: Thu, 04 May 2023 14:27:40 +0000
Message-ID: <229909.rc1185102159@nixpkgs.nixlore.dev>
In-Reply-To: <229909.patch.d7a9402f63e4@nixpkgs.nixlore.dev>
References: <229909@nixpkgs.nixlore.dev> <229909.patch.d7a9402f63e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229909#discussion_r1185102159
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vivictpp/default.nix b/pkgs/applications/video/vivictpp/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      cd $out
> +
> +      meson subprojects download
> +      find subprojects -type d -name .git -prune -execdir rm -r {} +
> +    '';
> +
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-J7B9l03r+D09a1mj6aChZfLHgYfNOJUHIpPr5LORKAE=";

This is the sketchiest bit of the PR. It... *should* be stable, but it is still fragile to bunch up multiple sources like this. The alternative (interpreting [`.wrap` files](https://github.com/vivictorg/vivictpp/tree/f682bec15cf69faa3c37b8fc5e27408b89da2281/subprojects) and placing the subprojects with nix) would need more reusable nixpkgs support though.
