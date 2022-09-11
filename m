From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.sqlite3: fix building for >= 1.5.0
Date: Sun, 11 Sep 2022 14:42:51 +0000
Message-ID: <190740.rc967839923@nixpkgs.nixlore.dev>
In-Reply-To: <190740.rc967837662@nixpkgs.nixlore.dev>
References: <190740@nixpkgs.nixlore.dev> <190740.rc967837662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190740#discussion_r967839923
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -639,7 +639,16 @@ in
> [...]
> -  sqlite3 = attrs: {
> +  sqlite3 = attrs: if lib.versionAtLeast attrs.version "1.5.0"
> +  then {
> +    nativeBuildInputs = [ pkg-config sqlite.dev ];
> +    buildInputs = [ sqlite.out ];
> +    buildFlags = [
> +      "--enable-system-libraries"
> +      "--with-pkg-config=${pkg-config}/bin/pkg-config"

I also don't think so. Is a full path needed here? Otherwise $PKG_CONFIG might work too, maybe?
