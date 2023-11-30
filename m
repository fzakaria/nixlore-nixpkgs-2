From: "YtvwlD" <YtvwlD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: Stop disabling yama by default
Date: Thu, 30 Nov 2023 11:59:53 +0000
Message-ID: <256159.rc1410571261@nixpkgs.nixlore.dev>
In-Reply-To: <256159.rc1405461517@nixpkgs.nixlore.dev>
References: <256159@nixpkgs.nixlore.dev> <256159.rc1405461517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256159#discussion_r1410571261
X-GitHub-Login: YtvwlD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -285,6 +285,10 @@
>  
>  - Package `cloud-sql-proxy` was renamed to `google-cloud-sql-proxy` as it cannot be used with other cloud providers.;
>  
> +- The Yama LSM is now enabled by default in the kernel, which prevents ptracing non-child processes.
> +  This means you will not be able to attach gdb to an existing process, but will need to start that process from gdb (so it is a child).
> +  Or you can set `boot.kernel.sysctl."kernel.yama.ptrace_scope"` to 0.
> +

https://github.com/NixOS/nixpkgs/pull/271171
