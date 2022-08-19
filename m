From: "eigengrau" <eigengrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sgrep: init at 1.94a
Date: Fri, 19 Aug 2022 14:11:01 +0000
Message-ID: <180874.rc950231703@nixpkgs.nixlore.dev>
In-Reply-To: <180874.rc949879745@nixpkgs.nixlore.dev>
References: <180874@nixpkgs.nixlore.dev> <180874.rc949879745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180874#discussion_r950231703
X-GitHub-Login: eigengrau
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

Applied.

> Also why do we need m4? That's really unusual.

sgrep shells out to m4 to pre-process expressions when the user wants to define and use custom macros.
