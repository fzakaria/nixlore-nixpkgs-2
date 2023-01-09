From: "0z13" <0z13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: devpi-server: add devpi-web plugin
Date: Mon, 09 Jan 2023 21:51:50 +0000
Message-ID: <209053.c1376377208@nixpkgs.nixlore.dev>
In-Reply-To: <209053@nixpkgs.nixlore.dev>
References: <209053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209053#issuecomment-1376377208
X-GitHub-Login: 0z13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

So currently i'm running devpi-web in an overlay like so:

```
self: super: 
	devpi-server = super.devpi-server.overrideAttrs (oa: rec {
	    propagatedBuildInputs = oa.propagatedBuildInputs ++ [ self.devpi-web ];
	});

	devpi-web = self.python3Packages.callPackage ./development/devpi-web {
	    # break loop by using unaltered (super) devpi-server
	    devpi-server = super.devpi-server;
	};
```

I'm adding devpi-web to devpi-servers propagatedBuildInputs so 
the package is discovered by setuptool's calling hooks. Now devpi-server and devpi-web's dependencies are circular, and won't build. So I refer to the old package
in my overlay.

Now I'm still learning nix/nixpkgs, and the way i'm getting this package to work now, admittedly is a bit to clunky to warrant merging it. But perhaps there's a more appropriate way to package this?

Anyway, really appreciate the response :)
