From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_5_7: init at 5.7.1
Date: Tue, 09 Jun 2020 11:26:30 +0000
Message-ID: <89820.rc437335658@nixpkgs.nixlore.dev>
In-Reply-To: <89820.rc436907463@nixpkgs.nixlore.dev>
References: <89820@nixpkgs.nixlore.dev> <89820.rc436907463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89820#discussion_r437335658
X-GitHub-Login: primeos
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

Yes, that would be ideal. However, there are two attributes (`linuxPackages_latest_hardened` and `linuxPackages_latest_xen_dom0_hardened`) so it seemed error prone to require two manual changes for this. I gave it another shot and modified the `hardenedLinuxPackagesFor` function to hopefully simplify this. What do you think? Alternatively I could give both attributes/functions `pkgs.linux_5_6` as you've suggested.
