From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 04 Mar 2024 19:34:04 +0000
Message-ID: <248547.rc1511695971@nixpkgs.nixlore.dev>
In-Reply-To: <248547.rc1511688141@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.rc1511688141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1511695971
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

As I mentioned above, my interpretation of the pair `(LD_LIBRARY_PATH, LD_FALLBACK_PATH)` is that one is used to override services, and the other to register missing services.

In case of these "drivers" we clearly want the latter, which clearly isn't currently supported upstream.
