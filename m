From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Fri, 19 Aug 2022 19:47:50 +0000
Message-ID: <181821.rc950515613@nixpkgs.nixlore.dev>
In-Reply-To: <181821.rc943732532@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.rc943732532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r950515613
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -1,33 +1,41 @@
> [...]
>  
>    cmakeFlags = [ "-DCTESTS=ON" ];
>    doCheck = true;
> -  checkTarget = "criterion_tests test";
> +  checkTarget = "test";
> +
> +  preConfigure = ''
> +    patchShebangs ci/isdir.py src/protocol/gen-pb.py

ok ok it is just that I build this software without needing this in my overlay.
