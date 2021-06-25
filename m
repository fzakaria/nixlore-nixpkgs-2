From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libint: init at 2.6.0
Date: Fri, 25 Jun 2021 20:09:31 +0000
Message-ID: <128083.rc659010928@nixpkgs.nixlore.dev>
In-Reply-To: <128083.rc658913069@nixpkgs.nixlore.dev>
References: <128083@nixpkgs.nixlore.dev> <128083.rc658913069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128083#discussion_r659010928
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Library for the evaluation of molecular integrals of many-body operators over Gaussian functions";
> +    homepage = "https://github.com/evaleev/libint";
> +    license = with licenses; [ lgpl3Only gpl3Only ];
> +    maintainers = [ maintainers.markuskowa ];
> +    platforms = platforms.linux;
> +    timeout = 3 * 3600; # Long build time, not parallelized.

The test build of this PR took a little bit more than two hours on an EPYC Rome system. It could even be that 3 hours is a bit too tight for Hydra. Unfortunately neither the code generation nor the actual compilation of the generated code runs on more than one CPU, making this a notorious long-runner build. ofBorg timed out here, which was expected.
