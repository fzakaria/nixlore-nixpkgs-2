From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update NDN stack to 0.8.0 and 22.12 releases
Date: Tue, 14 Feb 2023 01:14:08 +0000
Message-ID: <196434.rc1105187632@nixpkgs.nixlore.dev>
In-Reply-To: <196434.patch.b3c41de572f8@nixpkgs.nixlore.dev>
References: <196434@nixpkgs.nixlore.dev> <196434.patch.b3c41de572f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196434#discussion_r1105187632
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndn-cxx/default.nix b/pkgs/development/libraries/ndn-cxx/default.nix
> @@ -6,38 +6,37 @@
> [...]
>  
> -
> -  doCheck = false; # disabled since upstream tests fail (Net/TestFaceUri/ParseDev Bug #3896)
> +  doCheck = false;
>    checkPhase = ''
>      runHook preCheck
> -    LD_PRELOAD=build/ndn-cxx.so build/unit-tests
> +    LD_PRELOAD=build/libndn-cxx.so build/unit-tests # some tests fail in upstream, some fail because of the sandbox environment

Move the note to the side of `doCheck = false;`, to make the intention clear.
