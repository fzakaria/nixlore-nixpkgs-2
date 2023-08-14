From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 14 Aug 2023 20:40:53 +0000
Message-ID: <248547.rc1293949609@nixpkgs.nixlore.dev>
In-Reply-To: <248547.rc1292733153@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.rc1292733153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1293949609
X-GitHub-Login: jeff-hykin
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

> In case of nixpkgs, wouldn't it be an option in that case to wrap each program requiring a different libGL (using makeWrapper) setting LD_LIBRARY_PATH accordingly?

I don't think this can be done in general because of subprocesses. If python is wrapped with a LD_LIBRARY_PATH, then all of its subprocesses would have that ENV var. That would be very problematic for python dependencies
