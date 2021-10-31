From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: build reproducibly
Date: Sun, 31 Oct 2021 20:31:46 +0000
Message-ID: <142942.rc739872501@nixpkgs.nixlore.dev>
In-Reply-To: <142942.patch.f7cfc8f31993@nixpkgs.nixlore.dev>
References: <142942@nixpkgs.nixlore.dev> <142942.patch.f7cfc8f31993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142942#discussion_r739872501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -101,8 +101,21 @@ let
> [...]
> +        # We override these to make it build deterministically.
> +        # Very much inspired by what Debian did for reproducibility: https://salsa.debian.org/perl-team/interpreter/perl/blob/debian-5.26/debian/config.over
> +        # other distro solutions
> +        # https://github.com/bmwiedemann/openSUSE/blob/master/packages/p/perl/perl-reproducible.patch
> +        # https://github.com/archlinux/svntogit-packages/blob/packages/perl/trunk/config.over
> +        # A ticket has been opened upstream to possibly clean some of this up: https://rt.perl.org/Public/Bug/Display.html?id=133452
> +        cat > config.over <<EOF
> +        ${if stdenv.hostPlatform.isLinux then ''osvers="4.14.0"'' else "" }

```suggestion
        ${lib.optionalString stdenv.hostPlatform.isLinux ''osvers="4.14.0"''}
```
