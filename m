From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: 2021-10-01 -> 2021-10-05
Date: Wed, 06 Oct 2021 20:58:21 +0000
Message-ID: <140795.rc723670923@nixpkgs.nixlore.dev>
In-Reply-To: <140795.patch.0f2f5854b015@nixpkgs.nixlore.dev>
References: <140795@nixpkgs.nixlore.dev> <140795.patch.0f2f5854b015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140795#discussion_r723670923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -11,20 +11,26 @@ let
> [...]
> -    hash = "sha256-aFw5/F7/sYkYmxAnGeK8EwkoVrbEcjuJAD9YT+iW9Rw=";
> +    rev = "4d23479cdbd5ac6eb512c376ade58077b814b2b7";
> +    sha256 = "1il6pxbllf4rs0wf2s6q6h72m3p1d6ymgsllpkmadnw1agif0fri";
>    };
> +
> +  ccName = stdenv.cc.targetPrefix + (
> +    /**/ if stdenv.cc.isClang or false then "clang"
> +    else if stdenv.cc.isGNU or false then "gcc"

Shouldn't these functions return false instead of nil?
