From: "sophrosyne97" <sophrosyne97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termsyn: init at 1.8.7
Date: Thu, 22 Apr 2021 14:46:33 +0000
Message-ID: <120128.rc618470208@nixpkgs.nixlore.dev>
In-Reply-To: <120128.rc618008449@nixpkgs.nixlore.dev>
References: <120128@nixpkgs.nixlore.dev> <120128.rc618008449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120128#discussion_r618470208
X-GitHub-Login: sophrosyne97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/termsyn/default.nix b/pkgs/data/fonts/termsyn/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ mkfontscale ];
> +
> +  installPhase = ''
> +    install -m 644 -D *.pcf -t "$out/share/fonts/local"
> +    install -m 644 -D *.psfu -t "$out/share/kbd/consolefonts"
> +    mkfontdir "$out/share/fonts/local"

I installed to local because the build instructions in the readme say to install the .pcf files to /usr/share/fonts/local; is there a better location to keep them in?
