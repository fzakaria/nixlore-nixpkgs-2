From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-pmos-mobile: init at -pmos-2.2.0
Date: Sat, 01 May 2021 07:37:10 +0000
Message-ID: <121356.rc624437941@nixpkgs.nixlore.dev>
In-Reply-To: <121356.patch.e7694bd1f06c@nixpkgs.nixlore.dev>
References: <121356@nixpkgs.nixlore.dev> <121356.patch.e7694bd1f06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121356#discussion_r624437941
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-pmos-mobile/default.nix b/pkgs/applications/networking/browsers/firefox-pmos-mobile/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      cp src/policies.json $out/
> +      cp src/mobile-config-autoconfig.js $out/
> +      cp src/mobile-config-prefs.js $out/
> +    '';
> +
> +    fixupPhase = ''
> +      sed -i "s|/etc/mobile-config-firefox/userChrome.css|$out/userChrome.css|" $out/mobile-config-autoconfig.js
> +      sed -i "s|/usr/share/mobile-config-firefox/home.html|$out/home.html|" $out/policies.json

Use `substituteInPlace`.
