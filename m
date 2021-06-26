From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libint: init at 2.6.0
Date: Sat, 26 Jun 2021 09:40:23 +0000
Message-ID: <128083.rc659146307@nixpkgs.nixlore.dev>
In-Reply-To: <128083.rc658913069@nixpkgs.nixlore.dev>
References: <128083@nixpkgs.nixlore.dev> <128083.rc658913069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128083#discussion_r659146307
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

@roberth Just to clarify: the long build time has nothing todo with tests. It is simply an overly long serial process of code generation followed by its compilation. IIRC the standard timeout is 1h on hydra? If that is the case the build will definitely fail with the default timeout.
