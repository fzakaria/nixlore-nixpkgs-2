From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 22:26:49 +0000
Message-ID: <259039.rc1348065997@nixpkgs.nixlore.dev>
In-Reply-To: <259039.rc1347903885@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev> <259039.rc1347903885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#discussion_r1348065997
X-GitHub-Login: robryk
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

If we actually wanted an LSM for this, I think it would be much better to make one that would allow for simulation of file capabilities.
