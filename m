From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver: init at 9.0.0
Date: Tue, 23 Feb 2021 10:57:08 +0000
Message-ID: <114090.rc580940775@nixpkgs.nixlore.dev>
In-Reply-To: <114090.patch.c24218cdeb97@nixpkgs.nixlore.dev>
References: <114090@nixpkgs.nixlore.dev> <114090.patch.c24218cdeb97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114090#discussion_r580940775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trafficserver/default.nix b/pkgs/servers/trafficserver/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  # not using fetchFromGitHub as the git repo relies on submodules that are included in the tar file
> +  src = fetchurl {
> +    url = "https://www.apache.org/dyn/closer.cgi/trafficserver/trafficserver-${version}.tar.bz2";
> +    sha256 = "sha256-1cffdff67711828df21d942ceff8acc798cdc50f5de1a7158edb5037fd4c6945";
> +  };
> +
> +  nativeBuildInputs = [
> +    gcc

I am pretty sure we don't need gcc or make here and binutils is probably also part of the stdenv.
