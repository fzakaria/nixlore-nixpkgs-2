From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prismlauncher: add withWaylandGLFW override
Date: Thu, 05 Oct 2023 12:41:50 +0000
Message-ID: <259122.rc1347360742@nixpkgs.nixlore.dev>
In-Reply-To: <259122.patch.9175b939c1d3@nixpkgs.nixlore.dev>
References: <259122@nixpkgs.nixlore.dev> <259122.patch.9175b939c1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259122#discussion_r1347360742
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -24,44 +28,75 @@
> [...]
> +  shellWrapper = withWaylandGLFW;
> +
> +  prismlauncher' = prismlauncher-unwrapped.override {
>      inherit msaClientID gamemodeSupport;
>    };
>  in
> +
> +assert lib.assertMsg (withWaylandGLFW -> shellWrapper) "withWaylandGLFW requires shellWrapper";

I don't think this assertion can ever fail without manipulating the actual derivation source. Besides, I don't see the appeal of having `shellWrapper` in the first place.

If any future reader wants to understand what `lib.optional shellWrapper makeWrapper` does, it's just gonna lead them to `withWaylandGLFW` anyway. I don't think it helps much with readability, but rather convolutes the derivation with extra assertions like these.
