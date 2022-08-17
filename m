From: "0x715C" <0x715C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mopidy-ytmusic breaks on ytmusicapi-v0.22.0
Date: Wed, 17 Aug 2022 16:58:09 +0000
Message-ID: <181027.c1218274383@nixpkgs.nixlore.dev>
In-Reply-To: <181027@nixpkgs.nixlore.dev>
References: <181027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181027#issuecomment-1218274383
X-GitHub-Login: 0x715C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.3.6 is tagged now and has kmac's patch.
But until nixpkgs/pkgs/applications/audio/mopidy/ytmusic.nix is updated, this is what I came up with.
```
services.mopidy.extensionPackages = [
	(pkgs.mopidy-ytmusic.overrideAttrs (old: rec {
		version = "0.3.6";
		src = pkgs.python3Packages.fetchPypi {
			inherit version;
			pname = "Mopidy-YTMusic";
			sha256 = "nBNOTmi/mgPzZXVD7G0xfvvvyVChERWB/bjlvaTvrsU=";
		};
		postPatch = ''
			substituteInPlace setup.py \
			--replace 'ytmusicapi>=0.22.0,<0.23.0' 'ytmusicapi>=0.22.0'
		'';
	}))
];
```
