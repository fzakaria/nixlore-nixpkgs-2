From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libint: init at 2.6.0
Date: Sat, 26 Jun 2021 06:53:46 +0000
Message-ID: <128083.rc659130224@nixpkgs.nixlore.dev>
In-Reply-To: <128083.rc658913069@nixpkgs.nixlore.dev>
References: <128083@nixpkgs.nixlore.dev> <128083.rc658913069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128083#discussion_r659130224
X-GitHub-Login: roberth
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

```suggestion
```

We really only need to set this if we know that the tests are flaky. Otherwise, you're just cancelling valid builds on loaded machines, wasting maintainer time and build time when restarted.
