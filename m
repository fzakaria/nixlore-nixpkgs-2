From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 13.7.4 -> 13.8.4
Date: Fri, 12 Feb 2021 10:11:16 +0000
Message-ID: <112836.rc575115146@nixpkgs.nixlore.dev>
In-Reply-To: <112836.rc574922658@nixpkgs.nixlore.dev>
References: <112836@nixpkgs.nixlore.dev> <112836.rc574922658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112836#discussion_r575115146
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -201,14 +201,35 @@ in
> [...]
> -  gitlab-pg_query = attrs: lib.optionalAttrs (attrs.version == "1.3.0") {
> +  gitlab-pg_query = attrs: if (attrs.version == "1.3.0") then {
>      dontBuild = false;
>      postPatch = ''
>        sed -i 's;"https://gitlab.com.*";"${fetchurl {
>          url = "https://gitlab.com/gitlab-org/libpg_query/-/archive/gitlab-10-1.0.3/libpg_query-gitlab-10-1.0.3.tar.gz";
> -        sha256 = "1519x4v6wrk189mjg4hlfah0f7hjy3syg8kk8b6g644gdspzs26j";
> +        sha256 = "0000000000000000000000000000000000000000000000000000";

Not sure about one gemset, but this is the global nixpkgs gem-config, so another gemset could use the old version still.
