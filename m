From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/security/wrappers: fix for #98863
Date: Fri, 25 Nov 2022 16:21:16 +0000
Message-ID: <201536.rc1032585968@nixpkgs.nixlore.dev>
In-Reply-To: <201536.rc1027145147@nixpkgs.nixlore.dev>
References: <201536@nixpkgs.nixlore.dev> <201536.rc1027145147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201536#discussion_r1032585968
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

> If we consider things like SGID + setcap and having one but not the other applied confuses the wrapped executable, we should also fail on setuid/setgid failure, no?

No. There is no way to partially setgid (or to setuid-but-not-setgid or v.v.). In contrast that's very much not obvious with capabilities.

E:

> It just looks like the same invariants are enforced on execve and on changing the capability sets, but I did not look carefully so I definitely missed something (the question is whether it makes any difference).

I assume you mean execve of a binary with filecaps. If so, then even the interface is different (according to docs): there is supposedly no effective capset on files, but only a single effective bit that applies to all caps.
