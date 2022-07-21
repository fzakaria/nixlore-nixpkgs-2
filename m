From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jprofiler-agent: init at 13.0.2
Date: Thu, 21 Jul 2022 14:56:50 +0000
Message-ID: <179963.rc926781470@nixpkgs.nixlore.dev>
In-Reply-To: <179963@nixpkgs.nixlore.dev>
References: <179963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179963#discussion_r926781470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jprofiler/artefacts.nix b/pkgs/development/tools/java/jprofiler/artefacts.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +    x86_64-linux = {
> +      url = "https://download-gcdn.ej-technologies.com/jprofiler/jprofiler_linux_${downloadVersion}.tar.gz";
> +      hash = "sha256-x9I7l2ctquCqUymtlQpFXE6+u0Yg773qE6MvAxvCaEE=";
> +    };
> +    i686-linux = x86_64-linux;
> +    aarch64-linux = x86_64-linux;
> +    armhf-linux = x86_64-linux;

Instead of aliasing systems here we should just use stdenv.isLinux and stdenv.isDarwin.

With this the file should also be inlined into the default.nix.
