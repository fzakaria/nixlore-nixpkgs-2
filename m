From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitch: init at 0.1.6
Date: Wed, 21 Sep 2022 05:08:54 +0000
Message-ID: <192145.rc976039521@nixpkgs.nixlore.dev>
In-Reply-To: <192145.rc976031917@nixpkgs.nixlore.dev>
References: <192145@nixpkgs.nixlore.dev> <192145.rc976031917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192145#discussion_r976039521
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nitch/default.nix b/pkgs/tools/misc/nitch/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +nimPackages.buildNimPackage rec {
> +  pname = "nitch";
> +  version = "0.1.6";
> +  nimBinOnly = true;
> +  src = fetchFromGitHub {
> +    owner = "quasigod-io";
> +    repo = "nitch";
> +    rev = "42ad6899931dd5e0cec7b021c2b7e383fcc891f3";

If that's the case, what you could do is package the original and pull the nixos-specific patch separately similar to (for example) this:
https://github.com/NixOS/nixpkgs/blob/d3270d6b32c6a5404c2429e20ab75969d8376d1d/pkgs/tools/virtualization/udocker/default.nix#L28-L33

You can reference your upstream PR by taking the github commit link and appending `.patch` to it - in your case `https://github.com/unxsh/nitch/commit/6831cf96144f58c4da298a0bc9b50d33056f6c08.patch`

This way it will be easy to drop the patch when the version is bumped.
