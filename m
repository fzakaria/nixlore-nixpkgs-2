From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Tue, 13 Oct 2020 20:23:10 +0000
Message-ID: <99016.rc504235847@nixpkgs.nixlore.dev>
In-Reply-To: <99016.rc496077624@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev> <99016.rc496077624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#discussion_r504235847
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/photoprism/default.nix b/pkgs/servers/web-apps/photoprism/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  };
> +
> +in
> +stdenv.mkDerivation {
> +
> +  inherit pname version;
> +
> +  buildInputs = [

Any opinion on what would be cleaner?

- patching the source
- creating a wrapper with the proper PATH
- creating a wrapper that passes the commandline args
- not doing this in the derivation at all, but instead in the module
