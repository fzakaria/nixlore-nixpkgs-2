From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickfix: init at 1.15.1
Date: Fri, 04 Dec 2020 12:30:27 +0000
Message-ID: <105843.rc536065626@nixpkgs.nixlore.dev>
In-Reply-To: <105843.patch.d9c217495ce0@nixpkgs.nixlore.dev>
References: <105843@nixpkgs.nixlore.dev> <105843.patch.d9c217495ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105843#discussion_r536065626
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickfix/default.nix b/pkgs/development/libraries/quickfix/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  # More hacking out of the unittests
> +  preBuild = ''
> +    substituteInPlace Makefile --replace 'UnitTest++' ' '
> +  '';
> +
> +  configureFlags = [
> +    "--enable-shared=yes"
> +    "--enable-static=yes"

Usually we do not want to compile static libraries.
