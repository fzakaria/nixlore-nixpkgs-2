From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microdnf: init at 3.6.0, libdnf: init at 0.55.2
Date: Tue, 22 Dec 2020 22:59:31 +0000
Message-ID: <107348.rc547547349@nixpkgs.nixlore.dev>
In-Reply-To: <107348.rc547528254@nixpkgs.nixlore.dev>
References: <107348@nixpkgs.nixlore.dev> <107348.rc547528254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107348#discussion_r547547349
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/libdnf/default.nix b/pkgs/tools/package-management/libdnf/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    gettext
> +    pkgconfig
> +    check
> +  ];
> +
> +  propagatedBuildInputs = [

If the librepo really fails to build without this then it indeed should be propagated. But note that CMake tends to complain about stuff dependencies that are not actually needed.

Only dependencies listed in `Requires` in `result/lib/pkgconfig/libdnf.pc` (`glib-2.0`, `librepo` `rpm`, `sqlite3`) need to be propagated, those in `Requires.private` (`libsolv`, `libsolvext`) generally do not.
