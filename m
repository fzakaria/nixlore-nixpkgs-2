From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Sun, 13 Aug 2023 09:26:56 +0000
Message-ID: <248547.rc1292733153@nixpkgs.nixlore.dev>
In-Reply-To: <248547.patch.5fe338f4f4bf@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.patch.5fe338f4f4bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1292733153
X-GitHub-Login: Ma27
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

In case of nixpkgs, wouldn't it be an option in that case to wrap each program requiring a different libGL (using `makeWrapper`) setting LD_LIBRARY_PATH accordingly?
