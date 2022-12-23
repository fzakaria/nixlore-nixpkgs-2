From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mod_python: 3.5.0 -> unstable-2022-10-18, mod_wsgi2: remove, mod_wsgi: refactor derivation
Date: Fri, 23 Dec 2022 20:26:46 +0000
Message-ID: <207464.rc1056636287@nixpkgs.nixlore.dev>
In-Reply-To: <207464.patch.48ba7f97df51@nixpkgs.nixlore.dev>
References: <207464@nixpkgs.nixlore.dev> <207464.patch.48ba7f97df51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207464#discussion_r1056636287
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_python/default.nix b/pkgs/servers/http/apache-modules/mod_python/default.nix
> @@ -1,36 +1,32 @@
> [...]
> -  installFlags = [ "LIBEXECDIR=${placeholder "out"}/modules" ];
> -
> -  preInstall = ''
> -    mkdir -p $out/modules $out/bin
> -  '';
> +  installFlags = [
> +    "LIBEXECDIR=${placeholder "out"}/modules"
> +    "BINDIR=${placeholder "out"}/bin"

BTW, the included script (`$out/bin/mod_python`) is not working (it depends on `StringIO` that is removed in Python 3), but it is also not working in `master` since it is a non-wrapped Python script. And since nobody complained yet I don't think it is actually useful.
