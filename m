From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: ignore SIGINT while waiting for child
Date: Mon, 29 Mar 2021 17:10:20 +0000
Message-ID: <95360.rc603468447@nixpkgs.nixlore.dev>
In-Reply-To: <95360.rc559617087@nixpkgs.nixlore.dev>
References: <95360@nixpkgs.nixlore.dev> <95360.rc559617087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95360#discussion_r603468447
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
> @@ -145,6 +145,8 @@ int main(gint argc, gchar **argv) {
>    else {
>      int status;
>  
> +    fail_if(signal(SIGINT, SIG_IGN) == SIG_ERR);

Yeah, I needed `setpgid`, but I still couldn't get ^Z to work.

As for ^C, is there any reason chrootenv should deal with it?  It seems like if it's just a wrapper, the child process should be responsible.
