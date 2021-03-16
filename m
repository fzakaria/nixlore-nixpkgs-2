From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kodi.packages: refactor, netflix: init at 1.14.1
Date: Tue, 16 Mar 2021 12:35:36 +0000
Message-ID: <116493.rc595126919@nixpkgs.nixlore.dev>
In-Reply-To: <116493.rc594959294@nixpkgs.nixlore.dev>
References: <116493@nixpkgs.nixlore.dev> <116493.rc594959294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116493#discussion_r595126919
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/build-kodi-binary-addon.nix b/pkgs/applications/video/kodi/build-kodi-binary-addon.nix
> @@ -0,0 +1,31 @@
> [...]
> +{ name ? "${attrs.pname}-${attrs.version}"
> +, namespace
> +, version
> +, extraBuildInputs ? []
> +, extraRuntimeDependencies ? []
> +, extraInstallPhase ? "", ... } @ attrs:
> +toKodiAddon (stdenv.mkDerivation ({
> +  name = "kodi-" + name;

See comment above.
