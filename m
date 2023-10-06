From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Fri, 06 Oct 2023 05:57:13 +0000
Message-ID: <259039.rc1348273199@nixpkgs.nixlore.dev>
In-Reply-To: <259039.rc1347903885@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev> <259039.rc1347903885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#discussion_r1348273199
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -151,9 +152,55 @@ static int make_caps_ambient(const char *self_path) {
> [...]
> +    // glibc does this automatically in SUID binaries, but we'd like to cover this:
> +    //
> +    //  a) before it gets to glibc
> +    //  b) in binaries that are only granted ambient capabilities by the wrapper,
> +    //     but don't run with an altered effective UID/GID, nor directly gain
> +    //     capabilities themselves, and thus don't run in secure mode.
> +    //
> +    // We're using musl, which doesn't drop environment variables in secure mode,

I think some new syscall allowing for the capabilities to be passed on, and setting `AT_SECURE` if any permitted capability is not ambient, would be the best kernel-level solution. But this is really somewhat orthogonal to this PR, and it's probably only a fix in 10 years anyway.
