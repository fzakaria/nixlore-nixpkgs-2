From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniplayer: init at 1.7.0
Date: Sat, 10 Sep 2022 21:54:24 +0000
Message-ID: <190380.rc967707039@nixpkgs.nixlore.dev>
In-Reply-To: <190380.rc967695389@nixpkgs.nixlore.dev>
References: <190380@nixpkgs.nixlore.dev> <190380.rc967695389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190380#discussion_r967707039
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8276,6 +8276,10 @@ with pkgs;
>  
>    minidlna = callPackage ../tools/networking/minidlna { };
>  
> +  miniplayer = callPackage ../applications/audio/miniplayer {
> +    python3Packages = python39Packages;

I've removed that override. Strangely enough it didn't work for 3.10 [before](https://github.com/NixOS/nixpkgs/pull/190380#issuecomment-1241692956). I guess I've messed up with wrapping or something like that because while the wrapper itself was 3.10, internals where 3.9.
