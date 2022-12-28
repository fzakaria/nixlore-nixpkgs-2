From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfel: init at 1.3.2
Date: Wed, 28 Dec 2022 17:55:42 +0000
Message-ID: <170976.rc1058509767@nixpkgs.nixlore.dev>
In-Reply-To: <170976@nixpkgs.nixlore.dev>
References: <170976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170976#discussion_r1058509767
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xfel/default.nix b/pkgs/tools/misc/xfel/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    substituteInPlace 99-xfel.rules \
> +      --replace 'GROUP="users"' 'GROUP="felusers"' \
> +      --replace 'MODE="666"' 'MODE="660"'
> +
> +    install -Dm755 xfel $out/bin/xfel
> +    install -Dm644 99-xfel.rules $out/lib/udev/rules.d/xfel.rules
> +    install -Dm644 LICENSE $out/share/licenses/LICENSES

Why singular source, but plural destination?
