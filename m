From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_5_7: init at 5.7.1
Date: Mon, 08 Jun 2020 23:44:27 +0000
Message-ID: <89820.rc437060134@nixpkgs.nixlore.dev>
In-Reply-To: <89820.rc436907463@nixpkgs.nixlore.dev>
References: <89820@nixpkgs.nixlore.dev> <89820.rc436907463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89820#discussion_r437060134
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17118,8 +17126,9 @@ in
>    linux = linuxPackages.kernel;
>  
>    # Update this when adding the newest kernel major version!
> -  linuxPackages_latest = linuxPackages_5_6;
> +  linuxPackages_latest = linuxPackages_5_7;
>    linux_latest = linuxPackages_latest.kernel;
> +  linux_latest_for_hardened = linuxPackages_5_6.kernel; # The hardened patches can lag behind

Can we not just give the hardened kernels `linuxPackages_5_6.kernel` directly?
