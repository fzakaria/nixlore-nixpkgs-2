From: "tshaynik" <tshaynik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Tue, 12 Jul 2022 19:41:50 +0000
Message-ID: <137003.rc919348376@nixpkgs.nixlore.dev>
In-Reply-To: <137003.rc885146804@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.rc885146804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r919348376
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jigasi/default.nix b/pkgs/servers/jigasi/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  arch = "amd64";
> +  src = fetchurl {
> +    url = "https://download.jitsi.org/stable/${pname}_${version}-1_${arch}.deb";
> +    sha256 = "0riij1i3k33rgzs4gqjffvcrx18a1dmz825nzk85xpsh972z0a4n";
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;

As it stands, none of the Jitsi components are being built from source. They are Java/Maven projects that don't play very nicely with the mvn2nix tooling.
