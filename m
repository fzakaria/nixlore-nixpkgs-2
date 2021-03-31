From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: ignore SIGINT while waiting for child
Date: Wed, 31 Mar 2021 16:12:05 +0000
Message-ID: <95360.rc605033659@nixpkgs.nixlore.dev>
In-Reply-To: <95360.rc559617087@nixpkgs.nixlore.dev>
References: <95360@nixpkgs.nixlore.dev> <95360.rc559617087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95360#discussion_r605033659
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
> @@ -145,6 +145,8 @@ int main(gint argc, gchar **argv) {
>    else {
>      int status;
>  
> +    fail_if(signal(SIGINT, SIG_IGN) == SIG_ERR);

It's not like it should deal with it. But it should be the child that receive those rather than the parent - Is this still the case? The way I read the code is that the parent is ignoring sigint and the child won't receive it.

Here is an alternative approach that is used in systemd:
https://github.com/systemd/systemd-stable/commit/6f9c8af500fd4362d656917703eab4f941e7e45a#diff-986d1d7b30d37ed34cd2d166891190eb817018b0a2e485e0b455486c56746f31R58

parent does ` ioctl(STDIN_FILENO, TIOCNOTTY)` and child does `setsid`. According to the comments this seems to be cleaner? Regarding ctrl-z: from my understanding it should send SIGSTOP to the process that controls the terminal. Than waitpid would return WIFSIGNALED(status) == 1 and the wrapper would do a SIGSTOP on its own pid.
Here is how I handle that in cntr: https://github.com/Mic92/cntr/blob/b529dc67e27a3e1840afa6e65fd404c97e8b7321/src/attach/parent.rs#L39
This might be the more correct version because it also does SIGCONT after resuming.
