From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 56.0.0 -> 59.0.0
Date: Sun, 18 Jul 2021 08:17:27 +0000
Message-ID: <130248.rc671804014@nixpkgs.nixlore.dev>
In-Reply-To: <130248.rc671261434@nixpkgs.nixlore.dev>
References: <130248@nixpkgs.nixlore.dev> <130248.rc671261434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130248#discussion_r671804014
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -1,69 +1,138 @@
> [...]
>  
> +  buildPhase = phase "Build" "";
> +
> +  installPhase = phase "Install" "install";
> +
> +  doCheck = true;
> +
> +  checkPhase = phase "Check" "tests:run_unit";

When redefining a phase, you have to add the `runHook` to make sure `pre` and `post` phases are sourced.
