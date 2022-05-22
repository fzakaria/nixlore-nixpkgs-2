From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sun, 22 May 2022 11:38:33 +0000
Message-ID: <169296.rc878845871@nixpkgs.nixlore.dev>
In-Reply-To: <169296.rc878839549@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.rc878839549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r878845871
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine.nix
> @@ -0,0 +1,234 @@
> [...]
> +  dontUseGnConfigure = true;
> +
> +  # ninja builds some components with -Wno-format,
> +  # which cannot be set at the same time as -Wformat-security
> +  hardeningDisable = [ "format" ];
> +
> +  patches = [
> +    (fetchpatch {

Right. Can you add a comment explaining that? That's what we normally do for patches like this.
