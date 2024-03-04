From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 04 Mar 2024 19:27:06 +0000
Message-ID: <248547.rc1511688141@nixpkgs.nixlore.dev>
In-Reply-To: <248547.patch.5fe338f4f4bf@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.patch.5fe338f4f4bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1511688141
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/ld-fallback.patch b/pkgs/development/libraries/glibc/ld-fallback.patch
> @@ -0,0 +1,465 @@
> [...]
> +
> +Consider the following use cases:
> +
> +* Sometimes you just want to change a set of system libraries for a set of
> +  programs without changing the system default. For instance, if you have
> +  different GPUs requiring different libGL, CUDA, and/or OpenCL
> +  implementations. (Though, specifically for libGL there are better solutions
> +  for per-screen routing of OpenGL calls.)

> And the other issue ("change a set of system libraries for a set of
programs without changing the system default") doesn't seem applicable in the context of NixOS where DT_RUNPATH is used in build products which takes precedence over LD_FALLBACK_PATH. Or am I missing something here? @Ma27 

I think this is just a slightly misleading wording. The comment specifically enumerates various impurely-linked drivers, so I presume that is what was meant by "system libraries"
