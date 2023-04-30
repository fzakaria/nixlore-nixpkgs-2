From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/62] With lib is bad
Date: Sun, 30 Apr 2023 02:43:38 +0000
Message-ID: <229030.rc1181154672@nixpkgs.nixlore.dev>
In-Reply-To: <229030@nixpkgs.nixlore.dev>
References: <229030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229030#discussion_r1181154672
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
> @@ -118,8 +115,8 @@ in
> [...]
>  
>      # Prevent tests from accessing the Internet.
> -    networking.defaultGateway = mkOverride 150 "";
> -    networking.nameservers = mkOverride 150 [ ];
> +    networking.defaultGateway = lib.mkOverride 150 "";
> +    networking.nameservers = lib.mkOverride 150 [ ];
>  
>      system.requiredKernelConfig = with config.lib.kernelConfig; [

This is an example I will not touch. It is ugly but way less injustifiable than `meta = with lib; { maintainers = with pkgs.lib; . . .`
