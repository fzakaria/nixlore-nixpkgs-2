From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Fri, 06 Oct 2023 11:01:20 +0000
Message-ID: <259039.rc1348574694@nixpkgs.nixlore.dev>
In-Reply-To: <259039.patch.09325d24b685@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev> <259039.patch.09325d24b685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#discussion_r1348574694
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -151,9 +154,55 @@ static int make_caps_ambient(const char *self_path) {
> [...]
> +// executables that are merely granted ambient capabilities, rather than
> +// being SUID, and hence don't run in secure mode. We'd like them to
> +// defend those in depth as well, so we clear these explicitly.
> +//
> +// Except for MALLOC_CHECK_ (which is marked SXID_ERASE), these are all
> +// marked SXID_IGNORE (ignored in secure mode), so even the glibc version
> +// of this wrapper would leave them intact.
> +#define UNSECURE_ENVVARS_TUNABLES \

What is our process to review the list of new environment variables in future?
Since we no longer use glibc, this is now a manual task now.
