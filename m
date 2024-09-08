From: "vimpostor" <vimpostor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl changes file name
Date: Sun, 08 Sep 2024 14:56:37 +0000
Message-ID: <93520.c2336716840@nixpkgs.nixlore.dev>
In-Reply-To: <93520@nixpkgs.nixlore.dev>
References: <93520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93520#issuecomment-2336716840
X-GitHub-Login: vimpostor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the workaround, to avoid repeating the filename for `postFetch`, one can use:
```nix
pkgs.fetchurl rec {
	url = "https://github.com/path/to/your/single-file.ttf";
	hash = "sha256-YOURHASH";
	downloadToTemp = true;
	postFetch = "install -D $downloadedFile $out/" + builtins.baseNameOf url;
	recursiveHash = true;
}
```

Alternatively the same, but with `builtins.fetchurl`, which has the advantage that the provided hash is identical to the one you would get with `sha256sum` on the actual file, that you download:
```nix
pkgs.stdenv.mkDerivation rec {
	name = "YOURNAME";
	fetchurl = "https://github.com/path/to/your/single-file.ttf";
	src = builtins.fetchurl {
		url = fetchurl;
		name = "fetchurl";
		sha256 = "YOURHASH";
	};
	dontUnpack = true;
	installPhase = "install -D $src $out/" + builtins.baseNameOf fetchurl;
};
```
