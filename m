From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Fri, 29 Dec 2023 15:59:24 +0000
Message-ID: <245005.rc1438316120@nixpkgs.nixlore.dev>
In-Reply-To: <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1438316120
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -0,0 +1,93 @@
> [...]
> +          XRT_COMPOSITOR_LOG = mkDefault "debug";
> +          XRT_PRINT_OPTIONS = mkDefault "on";
> +          IPC_EXIT_ON_DISCONNECT = mkDefault "off";
> +        };
> +
> +        serviceConfig = {
> +          ExecStart = "${config.security.wrapperDir}/monado-service";
> +          Restart = "no";

> I am not sure how to reproduce this

I'm not sure how I even produced this anymore but this should fix the issue:

```suggestion
          Restart = "on-failure";
```
