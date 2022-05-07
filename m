From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.23.5+k3s1 -> 1.23.6+k3s1
Date: Sat, 07 May 2022 22:04:39 +0000
Message-ID: <171999.rc867399468@nixpkgs.nixlore.dev>
In-Reply-To: <171999.patch.527f2375d0c7@nixpkgs.nixlore.dev>
References: <171999@nixpkgs.nixlore.dev> <171999.patch.527f2375d0c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171999#discussion_r867399468
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -223,7 +221,6 @@ buildGoModule rec {
>    version = k3sVersion;
>  
>    src = k3sRepo;
> -  proxyVendor = true;

When I originally added this I left a note: https://github.com/NixOS/nixpkgs/pull/158089#discussion_r799256819

> Still seems to be required. I couldn't figure out an alternative.

I might have been mistaken then, or something else might have changed :man_shrugging:.

Either way, we can get rid of that, which has the benefit of avoiding an issue with `go mod download` not working on the current k3s release https://github.com/k3s-io/k3s/pull/5548

It simplifies the update script too, woo!
