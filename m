From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_5_7: init at 5.7.1
Date: Mon, 08 Jun 2020 18:26:18 +0000
Message-ID: <89820.rc436907463@nixpkgs.nixlore.dev>
In-Reply-To: <89820.patch.551a9887e285@nixpkgs.nixlore.dev>
References: <89820@nixpkgs.nixlore.dev> <89820.patch.551a9887e285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89820#discussion_r436907463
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

I don't really like introducing this attribute (shouldn't be visible to users, as it is only relevant for `linuxPackages_latest_hardened` and `linuxPackages_latest_xen_dom0_hardened`) but couldn't come up with a nicer quick hack :o I'm open for better ideas.

However, I do strongly feel like we really shouldn't have to wait for the hardened patches. Currently those aren't even available for 5.7 which was released on 2020-05-31 (already 8 days ago!).

@nequissimus do you have any ideas on how we could improve that?
