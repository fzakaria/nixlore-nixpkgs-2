From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Mathematica: refactored
Date: Mon, 09 May 2022 21:35:26 +0000
Message-ID: <172136.rc868489511@nixpkgs.nixlore.dev>
In-Reply-To: <172136.rc867824456@nixpkgs.nixlore.dev>
References: <172136@nixpkgs.nixlore.dev> <172136.rc867824456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172136#discussion_r868489511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/generic.nix b/pkgs/applications/science/math/mathematica/generic.nix
> @@ -0,0 +1,188 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  # This is primarily an IO bound build; there's little benefit to building remotely
> +  preferLocalBuild = true;
> +
> +  # All binaries are already stripped
> +  dontStrip = true;

Yes but the reason given in the comment would normally not qualify disabling stripping. If the binaries are already stripped and nix checking that takes a good minute or two, we could simply update the comment and leave it like it is.
