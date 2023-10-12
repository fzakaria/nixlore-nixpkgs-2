From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable more hardening options
Date: Thu, 12 Oct 2023 21:20:57 +0000
Message-ID: <260751.rc1357438207@nixpkgs.nixlore.dev>
In-Reply-To: <260751.rc1357312429@nixpkgs.nixlore.dev>
References: <260751@nixpkgs.nixlore.dev> <260751.rc1357312429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260751#discussion_r1357438207
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -95,7 +95,7 @@ stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> -  hardeningEnable = [ "pie" ];
> +  hardeningEnable = [ "fortify" "stackprotector" "pie" "relro" "bindnow" ];

1. You are precisely using "sketchy documentation guarantees" when setting `hardeningEnable`. Or do you truly  believe `fortify` will fortify the code because the _sketchy documentation_ guarantees it, at the same time you don't believe the _sketchy documentation_ guarantees `fortify` is already among the default hardening flags?
2.  The PR you cited talks about adding PIE to the list of default hardening flags, not about the gap between documentation and code. 
3. I concede that in that PR conversation some people pointed out packages that should have hardening flags enabled but it doesn't happen in practice. **However** they bring evidence, not mere guessing.
4. About this, have you verified the flags you explicitly set above effectively hardened openssh?
