From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/security/wrappers: fix for #98863
Date: Wed, 23 Nov 2022 22:55:33 +0000
Message-ID: <201536.rc1030925644@nixpkgs.nixlore.dev>
In-Reply-To: <201536.rc1027145147@nixpkgs.nixlore.dev>
References: <201536@nixpkgs.nixlore.dev> <201536.rc1027145147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201536#discussion_r1030925644
X-GitHub-Login: robryk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -125,113 +126,120 @@ static int make_caps_ambient(const char *self_path) {
> [...]
> +    }
> 
>      // Read the capabilities set on the wrapper and raise them in to
>      // the ambient set so the program we're wrapping receives the
>      // capabilities too!
> -    if (make_caps_ambient(self_path) != 0) {
> -        free(self_path);
> +    if (make_caps_ambient(exe_fd) != 0) {

Take a look at "Safety checking for capability-dumb binaries" section of [capabilities(7)](https://man7.org/linux/man-pages/man7/capabilities.7.html). I don't know if things that section says are not very misleading (that manpage is either self-contradictory or very hard to understand: https://bugzilla.kernel.org/show_bug.cgi?id=216667), but if not it implies that setting some-but-not-all capabilities could be a security issue for some targets.
