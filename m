From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etlegacy: init at 2.81.1
Date: Thu, 06 Apr 2023 02:37:58 +0000
Message-ID: <222633.rc1159226691@nixpkgs.nixlore.dev>
In-Reply-To: <222633.rc1156563231@nixpkgs.nixlore.dev>
References: <222633@nixpkgs.nixlore.dev> <222633.rc1156563231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222633#discussion_r1159226691
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  pak2 = fetchAsset
> +    { asset = "pak2.pk3";
> +    sha256 = "a48ab749a1a12ab4d9137286b1f23d642c29da59845b2bafc8f64e052cf06f3e";
> +    };
> +  fakeGit = writeScriptBin "git" ''
> +    #! ${stdenv.shell} -e
> +    if [ "$1" = "describe" ]; then
> +      if [ -r VERSION.txt ]; then

@teto for the time being I've used the simplified `fakeGit` script above, as I didn't see a robust way to use `substituteInPlace` on the cmake file.
