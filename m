From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termsyn: init at 1.8.7
Date: Sat, 24 Apr 2021 09:37:55 +0000
Message-ID: <120128.rc619635890@nixpkgs.nixlore.dev>
In-Reply-To: <120128.rc618008449@nixpkgs.nixlore.dev>
References: <120128@nixpkgs.nixlore.dev> <120128.rc618008449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120128#discussion_r619635890
X-GitHub-Login: SuperSandro2000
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

The instructions need to be adapted a bit for nixpkgs. We do not have the concept of ``/usr/local/``, or ``/usr/share/local`` because we don't need to. Our package manager is smart enough to cleanup after itself and you cannot manually copy things into those directories. So the local can be removed to keep things clean.
