From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix build on aarch64-darwin
Date: Fri, 30 Sep 2022 15:43:58 +0000
Message-ID: <193680.rc984725296@nixpkgs.nixlore.dev>
In-Reply-To: <193680.patch.4ef739adf115@nixpkgs.nixlore.dev>
References: <193680@nixpkgs.nixlore.dev> <193680.patch.4ef739adf115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193680#discussion_r984725296
X-GitHub-Login: abathur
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

Since only some of the tests fail, it seems like it'd be better to just disable the ones that do? (There's a list of them in the test output in https://github.com/NixOS/nixpkgs/issues/156807).
