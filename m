From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.poetry-core: revert update of vendored dependencies
Date: Thu, 09 Mar 2023 12:32:14 +0000
Message-ID: <220252.rc1130963215@nixpkgs.nixlore.dev>
In-Reply-To: <220252.rc1130953387@nixpkgs.nixlore.dev>
References: <220252@nixpkgs.nixlore.dev> <220252.rc1130953387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220252#discussion_r1130963215
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry-core/default.nix b/pkgs/development/python-modules/poetry-core/default.nix
> @@ -27,6 +29,20 @@ buildPythonPackage rec {
>      hash = "sha256-h3d0h+WCrrNlfPOlUx6Rj0aG6untD6MiunqvPj4yT+0=";
>    };
>  
> +  # revert update of vendored dependencies to unbreak e.g. zeroconf of x86_64-darwin
> +  patches = lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [

We need to take this upstream either way. We can't keep applying this patch forever. For now it prevents a hefty number of rebuilds on the other three platforms. Also we don't know if this breaks anything else.
