From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-pmos-mobile: init at -pmos-2.2.0
Date: Tue, 27 Jun 2023 11:01:55 +0000
Message-ID: <121356.rc1243553987@nixpkgs.nixlore.dev>
In-Reply-To: <121356.patch.e7694bd1f06c@nixpkgs.nixlore.dev>
References: <121356@nixpkgs.nixlore.dev> <121356.patch.e7694bd1f06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121356#discussion_r1243553987
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-pmos-mobile/default.nix b/pkgs/applications/networking/browsers/firefox-pmos-mobile/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +in wrapped.overrideAttrs (old: {
> +  buildCommand = old.buildCommand + ''
> +    # Inject default configs with AutoConfig commented out
> +    # They are problematic as the AutoConfig file is specified by wrapFirefox
> +    sed '/general\.config\.\(filename\|obscure_value\)/ s|^|//|g' < "${mobile-config-firefox}/mobile-config-prefs.js" > "$out/lib/${firefoxLibName}/defaults/pref/mobile-config-prefs.js"
> +
> +    # Inject forced configs
> +    cat "${mobile-config-firefox}/mobile-config-autoconfig.js" >> "$out/lib/${firefoxLibName}/mozilla.cfg"

I guess sedding out the auto-config from the upstream prefs.js is a valid alternative to what I did, which is building up our own prefs.js

Both are brittle in their own way, but this here might be slightly less maintenance burden.

The main advantage I see for my packaging is, that I'm copying out referenced files (userChrome.css and userContent.css), so the source package isn't referred to at runtime any more, but that might be outweighed by the more frequent need to compare upstream manually.
