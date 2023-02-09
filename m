From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/imaginary: init
Date: Thu, 09 Feb 2023 07:01:01 +0000
Message-ID: <215222.rc1101048540@nixpkgs.nixlore.dev>
In-Reply-To: <215222.rc1101017046@nixpkgs.nixlore.dev>
References: <215222@nixpkgs.nixlore.dev> <215222.rc1101017046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215222#discussion_r1101048540
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/imaginary.nix b/nixos/modules/services/networking/imaginary.nix
> @@ -0,0 +1,111 @@
> [...]
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
> +        RestrictRealtime = true;
> +        PrivateMounts = true;
> +        SystemCallFilter = [
> +          "@system-service"
> +        ] ++ lib.optionals (cfg.port >= 1024) [
> +          "~@privileged"

if this application needs privileges only for binding to low ports then this set can always be excluded. systemd filters don't inspect arguments to syscalls for the classification (only the syscall numbers), and `bind` isn't included in `@privileged`
