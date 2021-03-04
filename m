From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: 0.7.4 -> 0.8.2
Date: Thu, 04 Mar 2021 08:38:24 +0000
Message-ID: <115034.rc587262582@nixpkgs.nixlore.dev>
In-Reply-To: <115034.rc587099835@nixpkgs.nixlore.dev>
References: <115034@nixpkgs.nixlore.dev> <115034.rc587099835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115034#discussion_r587262582
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -10,69 +20,98 @@ assert z3Support -> z3 != null && lib.versionAtLeast z3.version "4.6.0";
> [...]
> +    nativeBuildInputs = [ cmake ];
> +    buildInputs = [ boost ]
> +      ++ lib.optionals z3Support [ z3 ]
> +      ++ lib.optionals cvc4Support [ cvc4 cln gmp ];
> +    checkInputs = [ ncurses python3 ];
> +
> +    # tests take 60+ minutes to complete, only run as part of passthru tests
> +    doCheck = false;

I think that 30+ mins is unacceptable for building a package. It puts way more strain on resources to be able to validates for long periods of time. Especially in cases of an overlay causing rebuilds, no one wants to sit through 2-4 hours of tests to be conducted. I would be okay with running a subset of tests, but I'm not sure of what is available, only documentation I could find is https://docs.soliditylang.org/en/latest/contributing.html#running-the-tests and I'm not super familiar with the project. I just have an interest in being able to compile solidity 0.8 dependent code.

Also, the ownership of security more on upstream than downstream. Really, I'm just trying to verify it's working as intended.
