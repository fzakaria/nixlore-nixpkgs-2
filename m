From: "zzywysm" <zzywysm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable more hardening options
Date: Thu, 12 Oct 2023 23:19:06 +0000
Message-ID: <260751.rc1357541576@nixpkgs.nixlore.dev>
In-Reply-To: <260751.rc1357312429@nixpkgs.nixlore.dev>
References: <260751@nixpkgs.nixlore.dev> <260751.rc1357312429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260751#discussion_r1357541576
X-GitHub-Login: zzywysm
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

Before I ever filed this pull request, this source code file already included a `hardeningEnable` declaration, indicating the intent of the package maintainer that they wanted to harden the openssh software.

I am updating the code to both respect the intent of the maintainer, and to increase the amount of hardening, as befits a security-critical package.

I am admittedly trusting the analysis in https://github.com/NixOS/nixpkgs/pull/206490 that suggests that hardening options declared explicitly in `hardeningEnable` will be respected, whereas if you have no `hardeningEnable` or `hardeningDisable` you're going to have a bad time.   My review of the relevant source code leads me to think that the analysis is accurate.

If your suspicions are correct, and my changes are a placebo, then that means that hardening is very broken tree-wide.  That's a problem that needs fixing, but it doesn't mean that this pull request is bad.  This pull request more comprehensively communicates maintainer intent using the current hardening machinery.  When the machinery is fixed, openssh will be more secure than ever.

Would you be happier if I file a documentation change that completely rejects the idea that software security is something worth striving for?  Then at least we could guarantee a measure of consistency, which seems very important to you.
