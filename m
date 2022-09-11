From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubyPackages.sqlite3: fix building for >= 1.5.0
Date: Sun, 11 Sep 2022 23:15:20 +0000
Message-ID: <190740.rc967902751@nixpkgs.nixlore.dev>
In-Reply-To: <190740.rc967837662@nixpkgs.nixlore.dev>
References: <190740@nixpkgs.nixlore.dev> <190740.rc967837662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190740#discussion_r967902751
X-GitHub-Login: viraptor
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

Could you explain what "is not cross fields." means here?

Anyway, I did confirm the entry is not needed. I got confused because `--with-pkg-config` on its own was failing :( But we seem to be ok without it.
