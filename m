From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickfix: init at 1.15.1
Date: Tue, 12 Jan 2021 22:44:50 +0000
Message-ID: <105843.rc556146118@nixpkgs.nixlore.dev>
In-Reply-To: <105843.rc536065626@nixpkgs.nixlore.dev>
References: <105843@nixpkgs.nixlore.dev> <105843.rc536065626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105843#discussion_r556146118
X-GitHub-Login: Ericson2314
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

@bhipple I think we can just skip that, because this is bog-standard automake, and one can use the static stdenv adapter to get static builds if one likes.
