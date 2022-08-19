From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sgrep: init at 1.94a
Date: Fri, 19 Aug 2022 07:19:08 +0000
Message-ID: <180874.rc949879745@nixpkgs.nixlore.dev>
In-Reply-To: <180874.patch.37681056c20e@nixpkgs.nixlore.dev>
References: <180874@nixpkgs.nixlore.dev> <180874.patch.37681056c20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180874#discussion_r949879745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/sgrep/default.nix b/pkgs/tools/text/sgrep/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    url = "https://www.cs.helsinki.fi/pub/Software/Local/Sgrep/sgrep-${version}.tar.gz";
> +    sha256 = "sha256-1bFkeOOrRHNeJCg9LYldLJyAE5yVIo3zvbKsRGOV+vk=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  preFixup = ''
> +    wrapProgram $out/bin/sgrep \

This should be done in postInstall. Also why do we need m4? That's really unusual.
