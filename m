From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Rpiplay
Date: Fri, 30 Apr 2021 01:44:22 +0000
Message-ID: <121117.rc623530692@nixpkgs.nixlore.dev>
In-Reply-To: <121117.patch.0527101bf794@nixpkgs.nixlore.dev>
References: <121117@nixpkgs.nixlore.dev> <121117.patch.0527101bf794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121117#discussion_r623530692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rpiplay/default.nix b/pkgs/servers/rpiplay/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  patches = [
> +    # allow rpiplay to be used with firewall enabled.
> +    # sets static ports 7000 7100 (tcp) and 6000 6001 7011 (udp)
> +    (fetchpatch {
> +      name = "use-static-ports.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/FD-/RPiPlay/pull/196.patch";

Please fetch the commit instead of the PR. The PR can still change which would invalidate the hash.
