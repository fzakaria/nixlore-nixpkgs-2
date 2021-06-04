From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiterunner: init at 1.0.2
Date: Fri, 04 Jun 2021 08:16:06 +0000
Message-ID: <125583.rc645381998@nixpkgs.nixlore.dev>
In-Reply-To: <125583.rc645193110@nixpkgs.nixlore.dev>
References: <125583@nixpkgs.nixlore.dev> <125583.rc645193110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125583#discussion_r645381998
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kiterunner/default.nix b/pkgs/tools/security/kiterunner/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "084jywgqjj2hpaprdcb9a7i8hihphnfil0sx3wrlvjpa8sk0z1mw";
> +  };
> +
> +  vendorSha256 = "1nczzzsnh38qi949ki5268y39ggkwncanc1pv7727qpwllzl62vy";
> +
> +  preBuild = ''
> +    buildFlagsArray+=("-ldflags" "-s -w -X github.com/assetnote/kiterunner/cmd/kiterunner/cmd.Version=${version}")
> +  '';

This will change with https://github.com/NixOS/nixpkgs/pull/125520. One too many issue with `buildFlagsArray = []` in the past.
