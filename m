From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Font joypixels emoji
Date: Fri, 07 Aug 2020 21:55:20 +0000
Message-ID: <94892.rc467299543@nixpkgs.nixlore.dev>
In-Reply-To: <94892.patch.5902a08028d4@nixpkgs.nixlore.dev>
References: <94892@nixpkgs.nixlore.dev> <94892.patch.5902a08028d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94892#discussion_r467299543
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/joypixels/default.nix b/pkgs/data/fonts/joypixels/default.nix
> @@ -1,24 +1,95 @@
> [...]
> +
> +let inherit (stdenv.hostPlatform) system;
> +
> +    throwSystem = throw "Unsupported system: ${system}";
> +
> +    systemTag = {
> +      x86_64-darwin = "nix-darwin";
> +      x86_64-linux = "nix-os";

All these switches could be combined into one, e.g. with something like this:
```nix
let
  systemVars = {
    x86_64-darwin = rec {
      systemTag = "nix-darwin";
      capitalized = systemTag;
      fontFile = "Apple%20Color%20Emoji.ttc";
      name = "joypixels-apple-color-emoji.tcc";
      url = "...";
      sha256 = "...";
      # ..
    };
    x86_64-linux = { ... };
  }.${system} or (throw "Unsupported system: ${system}");
in { ... }
```

I'd also try to remove the number of variables needed, making it as simple as possible, even if this means having a value duplicated once.
