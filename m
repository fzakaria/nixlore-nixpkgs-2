From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VMware guest additions support for aarch64
Date: Thu, 29 Sep 2022 08:54:39 +0000
Message-ID: <147650.c1261975488@nixpkgs.nixlore.dev>
In-Reply-To: <147650@nixpkgs.nixlore.dev>
References: <147650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147650#issuecomment-1261975488
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump. Please change this so that we can at least use the guest tools in headless mode as mentioned here:

> It looks like `xorg.xf86inputvmmouse` is only pulled in when `virtualisation.vmware.guest.headless = false`:
> 
> https://github.com/NixOS/nixpkgs/blob/386234e2a61e1e8acf94dfa3a3d3ca19a6776efb/nixos/modules/virtualisation/vmware-guest.nix#L65-L81
> 
> Maybe the assertion could be relaxed a bit?
> 
> ```diff
>      assertions = [ {
> -      assertion = pkgs.stdenv.hostPlatform.isx86;
> +      assertion = pkgs.stdenv.hostPlatform.isx86 && !cfg.headless;
>        message = "VMWare guest is not currently supported on ${pkgs.stdenv.hostPlatform.system}";
>     } ];
> ```
