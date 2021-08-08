From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stage-1: Log to secondary consoles
Date: Sun, 08 Aug 2021 23:48:02 +0000
Message-ID: <123039.rc684847077@nixpkgs.nixlore.dev>
In-Reply-To: <123039.patch.ba059150963f@nixpkgs.nixlore.dev>
References: <123039@nixpkgs.nixlore.dev> <123039.patch.ba059150963f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123039#discussion_r684847077
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1-init.sh b/nixos/modules/system/boot/stage-1-init.sh
> @@ -15,6 +15,21 @@ export LD_LIBRARY_PATH=@extraUtils@/lib
>  export PATH=@extraUtils@/bin
>  ln -s @extraUtils@/bin /bin
>  
> +
> +# `-f true` to force bootlogd to fork itself. bootlogd will only fork once it's ready to consume logs.  Otherwise it could skip the first few lines.
> +# `-p` ensures required mount points are mounted.
> +# `-l` logs to /dev/kmsg too

```suggestion
# `-k` logs to /dev/kmsg too
```
