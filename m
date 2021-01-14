From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: fix applying capabilities
Date: Thu, 14 Jan 2021 07:46:31 +0000
Message-ID: <109342.rc557123312@nixpkgs.nixlore.dev>
In-Reply-To: <109342.patch.eadffd915463@nixpkgs.nixlore.dev>
References: <109342@nixpkgs.nixlore.dev> <109342.patch.eadffd915463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109342#discussion_r557123312
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
> @@ -23,182 +25,173 @@ extern char **environ;
> [...]
> +        if (prctl(PR_CAP_AMBIENT, PR_CAP_AMBIENT_RAISE, (unsigned long) cap, 0, 0)) {
> +            fprintf(stderr, "cannot raise the capability %d into the ambient set: %s\n", cap, strerror(errno));
> +            return 1;
> +        }
> +        if (getenv(wrapper_debug)) {
> +            fprintf(stderr, "raised %d into the ambient capability set\n", cap);
> +        }
> +>>>>>>> f4f3d559c0f (nixos/wrappers: fix applying capabilities)

dough!
