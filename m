From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow enabling QUIC packet routing using eBPF
Date: Thu, 14 Sep 2023 19:19:30 +0000
Message-ID: <254440.rc1326417894@nixpkgs.nixlore.dev>
In-Reply-To: <254440.patch.64fe8c929292@nixpkgs.nixlore.dev>
References: <254440@nixpkgs.nixlore.dev> <254440.patch.64fe8c929292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254440#discussion_r1326417894
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -783,6 +787,16 @@ in
> [...]
>  
> +      enableQuicBPF = mkOption {
> +        default = false;
> +        type = types.bool;
> +        description = lib.mdDoc ''
> +          Enables routing of QUIC packets using eBPF. When enabled, this allows
> +          to support QUIC connection migration. The directive is only supported
> +          on Linux 5.7+.

```suggestion
          on Linux 5.7+. Note that enabling this option will make nginx run with extended capabilities that are usually limited to processes running as root namely `CAP_SYS_ADMIN` and `CAP_NET_ADMIN`
```
