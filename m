From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfel: init at 1.3.2
Date: Wed, 28 Dec 2022 18:50:14 +0000
Message-ID: <170976.rc1058533364@nixpkgs.nixlore.dev>
In-Reply-To: <170976.rc1058509767@nixpkgs.nixlore.dev>
References: <170976@nixpkgs.nixlore.dev> <170976.rc1058509767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170976#discussion_r1058533364
X-GitHub-Login: felixsinger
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

Fixed the filename but I guess the directory name is kind of a standard path.
