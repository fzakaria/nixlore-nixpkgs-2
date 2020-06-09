From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_5_7: init at 5.7.1
Date: Tue, 09 Jun 2020 13:13:50 +0000
Message-ID: <89820.rc437406277@nixpkgs.nixlore.dev>
In-Reply-To: <89820.rc436907463@nixpkgs.nixlore.dev>
References: <89820@nixpkgs.nixlore.dev> <89820.rc436907463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89820#discussion_r437406277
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

@xaverdh yes, thanks. I considered that as well but given that no one else uses is (only the old `self` attribute ist there) and that it's so far away from the other kernel related definitions (which might make it more difficult to find) I decided to drop that idea for now.
