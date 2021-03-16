From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 12:35:44 +0000
Message-ID: <116493.rc595127029@nixpkgs.nixlore.dev>
In-Reply-To: <116493.rc594960595@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.rc594960595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r595127029
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/build-kodi-addon.nix b/pkgs/applications/video/kodi/build-kodi-addon.nix
> @@ -0,0 +1,21 @@
> [...]
> +, sourceDir ? ""
> +, ... } @ attrs:
> +toKodiAddon (stdenv.mkDerivation ({
> +  name = "kodi-" + name;
> +
> +  dontStrip = true;
> +
> +  extraRuntimeDependencies = [ ];

From what I can gather that was there to avoid a check for non existent property. I believe this may have been fixed.... but will leave that as is for now. I think I can clean this up in a future PR.
