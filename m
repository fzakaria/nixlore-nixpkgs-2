From: "robryk" <robryk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/security/wrappers: fix for #98863
Date: Fri, 25 Nov 2022 12:28:55 +0000
Message-ID: <201536.rc1032408850@nixpkgs.nixlore.dev>
In-Reply-To: <201536.rc1027145147@nixpkgs.nixlore.dev>
References: <201536@nixpkgs.nixlore.dev> <201536.rc1027145147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201536#discussion_r1032408850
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

In the filecap case, it's unclear which "you" did you mean. There is whoever set the filecap, and also whoever executes the filecap binary.

Whoever has the ability to set filecaps on a file can already exercise them however they wish, so they gain nothing from being able to confuse a binary that doesn't have any other filecaps. They are in a similar position to someone who runs with those caps and then can mess with them using setcap -- they already have them and so confusing anyone _who doesn't have additional permissions_ is not an escalation.

On the other hand it would be a potential escalation if someone who can run a filecap binary could cause it to be confused in that way, because when they run that binary it has some authority that they don't have.
