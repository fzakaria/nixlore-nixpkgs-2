From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpdecimal: split C++ library into separate output
Date: Sun, 19 Feb 2023 18:11:23 +0000
Message-ID: <216534.c1436056009@nixpkgs.nixlore.dev>
In-Reply-To: <216534@nixpkgs.nixlore.dev>
References: <216534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216534#issuecomment-1436056009
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you need to add `-p mpdecimal.out` explicitly to get headers in nix-shell. It works when you put `mpdecimal` into `buildInputs`, though:

```test.nix
with (import ./. { });
stdenv.mkDerivation {
  name = "whatever";
  buildInputs = [ mpdecimal ];
}
```

And with `nix-shell test.nix` `g++` can find headers.

Re `libmpdecimalxx`: can you elaborate? You suggest to have extra name in `all-packages.nix`, in addition to just `mpdecimal`?
