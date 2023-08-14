From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 14 Aug 2023 12:03:02 +0000
Message-ID: <248547.rc1293373016@nixpkgs.nixlore.dev>
In-Reply-To: <248547.rc1292733153@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.rc1292733153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1293373016
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/ld-fallback.patch b/pkgs/development/libraries/glibc/ld-fallback.patch
> @@ -0,0 +1,275 @@
> [...]
> +  the same effect as LD_LIBRARY_PATH from the perspective of the closed-source
> +  program's vendor, thus making it unlikely they would ever touch
> +  LD_FALLBACK_PATH. But it can be used by other tools to supply needed default
> +  libraries to the closed-source program in question.
> +
> +- Similarly, sometimes you just want to change the underlying library for a
> +  set of programs without changing the system default. For instance, if you
> +  have different GPUs requiring different libGL's (though, specifically for

Yes, except some programs completely override LD_LIBRARY_PATH internally.
