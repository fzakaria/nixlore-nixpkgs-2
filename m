From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: fetchgit -> fetchzip (git.kernel.org)
Date: Mon, 04 Dec 2023 21:18:26 +0000
Message-ID: <237920.rc1414511631@nixpkgs.nixlore.dev>
In-Reply-To: <237920.patch.3d6942c9a49e@nixpkgs.nixlore.dev>
References: <237920@nixpkgs.nixlore.dev> <237920.patch.3d6942c9a49e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237920#discussion_r1414511631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix b/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
> @@ -7,10 +7,8 @@ mkDerivation rec {
> [...]
>    version = "2.2.1";
>  
> -  src = fetchgit {
> -    url = "https://git.kernel.org/pub/scm/utils/trace-cmd/kernel-shark.git/";
> -    rev = "kernelshark-v${version}";
> -    hash = "sha256-V25IzPDOt6V03wgIa/AJ0T8mRaGmXYuMCcvbSOKleY0=";
> +  src = fetchzip {
> +    url = "https://git.kernel.org/pub/scm/utils/trace-cmd/kernel-shark.git/snapshot/kernelshark-v${version}.tar.gz";

We need to set a hash here 😅
