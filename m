From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] js8call: init at 2.2.0
Date: Tue, 21 Jun 2022 19:37:53 +0000
Message-ID: <178374.rc902998358@nixpkgs.nixlore.dev>
In-Reply-To: <178374.rc902651425@nixpkgs.nixlore.dev>
References: <178374@nixpkgs.nixlore.dev> <178374.rc902651425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178374#discussion_r902998358
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/js8call/default.nix b/pkgs/applications/radio/js8call/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    repo = pname;
> +    rev = "24677a00343c2f3cc53f6762466a4b11893094f8";
> +    sha256 = "sha256-4yGxfG1sdOwOOEhoD664TW7rcajUQzRyH/kqTVMpop0=";
> +  };
> +
> +  nativeBuildInputs = [ wrapQtAppsHook ];
> +  buildInputs = [
> +    pkg-config

D'oh, I always mix these up. I have moved some other build time dependencies to nativeBuildInputs, however if I move pkg-config there it fails to find libusb and hamlib. Is there something I need to do to inform pkg-config about these libraries?

It builds fine if I throw everything in to buildInputs within mkShell.
