From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypcap: fix build on Python 3.9
Date: Sun, 14 Feb 2021 10:27:35 +0000
Message-ID: <112750.rc575787248@nixpkgs.nixlore.dev>
In-Reply-To: <112750.rc574619013@nixpkgs.nixlore.dev>
References: <112750@nixpkgs.nixlore.dev> <112750.rc574619013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112750#discussion_r575787248
X-GitHub-Login: fabaff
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

I replaced it with `substituteInPlace`. It's a very specific patch which could not be re-used elsewhere.
