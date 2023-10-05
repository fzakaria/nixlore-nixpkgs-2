From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 21:32:41 +0000
Message-ID: <259039.rc1348005699@nixpkgs.nixlore.dev>
In-Reply-To: <259039.rc1347903885@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev> <259039.rc1347903885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#discussion_r1348005699
X-GitHub-Login: edef1c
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

The kernel code that sets AT_SECURE sets it in three cases: UID/GID ≠ effective UID/GID, file capability bits (but not ambient caps, as discussed), and LSMs requesting it.

I don't have much experience with LSMs, but I think it would be very worthwhile to research either figuring out how to configure an existing LSM to cover this, or writing a small LSM of our own.

Having a single entry point for legitimate privilege escalation is a security boon in many ways, but the ambient capability case throws a bit of a wrench in the works. If we cover it with an LSM, we should be golden.

That said, I'd like to make sure we don't block _this_ PR on that work; it's a pre-existing issue that is neither worsened nor improved by this change.
