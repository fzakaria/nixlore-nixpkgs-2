From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Sat, 10 Apr 2021 06:32:15 +0000
Message-ID: <118921.rc611005352@nixpkgs.nixlore.dev>
In-Reply-To: <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r611005352
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +  unvanquished-assets = stdenv.mkDerivation {
> +    pname = "unvanquished-assets";
> +    inherit version;
> +
> +    src = fetchurl {
> +      # master as of 2021-04-09: the 0.51.2 script isn't as great
> +      url = "https://raw.githubusercontent.com/Unvanquished/Unvanquished/2783e77acc2e41fc1f717124394ed851f1b612e6/download-paks";

How about unifying this with the Unvanquished sources ?

e.g.
```
unvanquished-sources = pkgs.fetchFromGitHub {
    owner = "Unvanquished";
    repo = "Unvanquished";
    rev = "v${version}";
    hash="sha256-1psegPxm2O8iBJIYpxjdauMLv5MWZvn0MtqbimgtF+o=";
};
[...]
src = "${unvanquished-sources}/download-paks";
```
