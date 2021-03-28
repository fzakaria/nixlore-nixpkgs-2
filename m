From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrootenv: ignore SIGINT while waiting for child
Date: Sun, 28 Mar 2021 10:29:33 +0000
Message-ID: <95360.rc602861323@nixpkgs.nixlore.dev>
In-Reply-To: <95360.rc559617087@nixpkgs.nixlore.dev>
References: <95360@nixpkgs.nixlore.dev> <95360.rc559617087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95360#discussion_r602861323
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

setpgid might be also required: https://www.gnu.org/software/libc/manual/html_node/Launching-Jobs.html
