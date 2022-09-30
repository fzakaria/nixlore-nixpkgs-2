From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix build on aarch64-darwin
Date: Fri, 30 Sep 2022 17:23:42 +0000
Message-ID: <193680.rc984803624@nixpkgs.nixlore.dev>
In-Reply-To: <193680.rc984725296@nixpkgs.nixlore.dev>
References: <193680@nixpkgs.nixlore.dev> <193680.rc984725296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193680#discussion_r984803624
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python2-modules/scandir/default.nix b/pkgs/development/python2-modules/scandir/default.nix
> @@ -1,14 +1,17 @@
> [...]
>      inherit pname version;
> -    sha256 ="1bkqwmf056pkchf05ywbnf659wqlp6lljcdb0y88wr9f0vv32ijd";
> +    sha256 = "1bkqwmf056pkchf05ywbnf659wqlp6lljcdb0y88wr9f0vv32ijd";
>    };
>  
> +  # https://github.com/NixOS/nixpkgs/issues/156807
> +  doCheck = stdenv.hostPlatform.system != "aarch64-darwin";
> +

I think it will be much simpler to disable all the tests, since `checkPhase` has been overridden, so `disabledTests` has no effect.
