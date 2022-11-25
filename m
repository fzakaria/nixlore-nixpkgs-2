From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/security/wrappers: fix for #98863
Date: Fri, 25 Nov 2022 15:11:46 +0000
Message-ID: <201536.rc1032539747@nixpkgs.nixlore.dev>
In-Reply-To: <201536.rc1027145147@nixpkgs.nixlore.dev>
References: <201536@nixpkgs.nixlore.dev> <201536.rc1027145147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201536#discussion_r1032539747
X-GitHub-Login: 7c6f434c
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

You whoever plays with a system to make a point to be honest (i.e. you do have root to setup a silly situation with containers and setcap and seccomp and whatever else should not be mixed, and then as a non-root user you do something you are not supposed to be able to do!)

It just looks like the same invariants are enforced on execve and on changing the capability sets, but I did not look carefully so I definitely missed something (the question is whether it makes any difference). 

If we consider things like SGID + setcap and having one but not the other applied confuses the wrapped executable, we should also fail on setuid/setgid failure, no?
