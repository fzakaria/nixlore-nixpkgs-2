From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rgxg: Init at 0.1.2
Date: Fri, 02 Oct 2020 20:22:28 +0000
Message-ID: <99302.rc499033348@nixpkgs.nixlore.dev>
In-Reply-To: <99302.rc498835846@nixpkgs.nixlore.dev>
References: <99302@nixpkgs.nixlore.dev> <99302.rc498835846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99302#discussion_r499033348
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rgxg/default.nix b/pkgs/tools/text/rgxg/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    url = "https://github.com/rgxg/rgxg/releases/download/v${version}/rgxg-${version}.tar.gz";
> +    sha256 = "554741f95dcc320459875c248e2cc347b99f809d9555c957d763d3d844e917c6";
> +  };
> +
> +  outputs = [ "bin" "doc" "man" "dev" "lib" "out" ];
> +
> + doInstallCheck = true;
> + installCheckTarget = "check";

I see you are new :) Welcome aboard. I don't know where you borrowed that from, but it's considered more common to use `doCheck = true`. `check` is the default check (make) target for `doCheck`, so you should spare yourself 1 line of from the expression. For more info, refer to https://nixos.org/nixpkgs/manual/#chap-stdenv .
