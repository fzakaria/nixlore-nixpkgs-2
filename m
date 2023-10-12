From: "zzywysm" <zzywysm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable more hardening options
Date: Thu, 12 Oct 2023 21:28:16 +0000
Message-ID: <260751.rc1357443879@nixpkgs.nixlore.dev>
In-Reply-To: <260751.rc1357312429@nixpkgs.nixlore.dev>
References: <260751@nixpkgs.nixlore.dev> <260751.rc1357312429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260751#discussion_r1357443879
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

1.  I don't understand this.
2. I thought that "filing a documentation bug to acknowledge NixOS's security weaknesses" was an inferior option to "file a pull request to ensure the most security-critical package explicitly opts-into more hardening".  Do you agree or disagree?
3. Some more strong evidence can be found in PR https://github.com/NixOS/nixpkgs/pull/206490
4. No, I felt that merely adopting the same hardening options as Ubuntu and Debian was an appropriate measure.
