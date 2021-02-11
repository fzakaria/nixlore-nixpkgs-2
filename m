From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypcap: fix build on Python 3.9
Date: Thu, 11 Feb 2021 15:59:00 +0000
Message-ID: <112750.rc574619013@nixpkgs.nixlore.dev>
In-Reply-To: <112750.patch.a301ada7c005@nixpkgs.nixlore.dev>
References: <112750@nixpkgs.nixlore.dev> <112750.patch.a301ada7c005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112750#discussion_r574619013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypcap/default.nix b/pkgs/development/python-modules/pypcap/default.nix
> @@ -1,34 +1,63 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1zscfk10jpqwxgc8d84y8bffiwr92qrg2b24afhjwiyr352l67cf";
>    };
>  
>    patches = [
>      # The default setup.py searchs for pcap.h in a static list of default
>      # folders. So we have to add the path to libpcap in the nix-store.
>      (writeText "libpcap-path.patch"

Can we move this inline patch to a file?
