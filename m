From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: fix applying capabilities
Date: Thu, 14 Jan 2021 09:00:08 +0000
Message-ID: <109342.rc557234529@nixpkgs.nixlore.dev>
In-Reply-To: <109342.rc557186697@nixpkgs.nixlore.dev>
References: <109342@nixpkgs.nixlore.dev> <109342.rc557186697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109342#discussion_r557234529
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -23,182 +25,172 @@ extern char **environ;
> [...]
> -    {
> -        perror("cannot raise the capability into the Inheritable set\n");
> -        exit(1);
> +static char *wrapper_debug = "WRAPPER_DEBUG";
> +
> +#define CAP_SETPCAP 8
> +
> +#if __BYTE_ORDER == __BIG_ENDIAN

I think it is better to always include it so errors, so potential errors from including are catched on little endian as well (i.e. re-defined prototypes). It won't have any runtime overhead in any case.
