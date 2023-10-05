From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 19:54:24 +0000
Message-ID: <259039.rc1347903885@nixpkgs.nixlore.dev>
In-Reply-To: <259039.patch.09325d24b685@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev> <259039.patch.09325d24b685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#discussion_r1347903885
X-GitHub-Login: delroth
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

Nit: I am a tiny bit worried that we're trading the attack surface of glibc for mismatched security expectations between musl and glibc re: suid handling. I think this is the right risk tradeoff regardless, but if we don't track things closely we might miss something else in the future that glibc does in the `AT_SECURE` case but musl doesn't.

I don't really have a suggestion of how this could be done otherwise - I wish we could pass through the AT_SECURE flag somehow when executing the wrapped binary. I wonder if such a mechanism exists already, or whether we should ask kernel folks to consider it...
