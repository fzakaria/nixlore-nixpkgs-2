From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Wed, 03 Mar 2021 20:14:44 +0000
Message-ID: <108354.rc586746764@nixpkgs.nixlore.dev>
In-Reply-To: <108354.rc584754669@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev> <108354.rc584754669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#discussion_r586746764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "3.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "valhalla";
> +    repo = "valhalla";
> +    rev = version;
> +    sha256 = "04vxvzy6hnhdvb9lh1p5vqzzi2drv0g4l2gnbdp44glipbzgd4dr";
> +    fetchSubmodules = true;

> If a security vulnerability is discovered in rapidjson, then updating the nixpkgs rapidjson should cause a rebuild of valhalla that fixes it (or breaks valhalla).

That is the only part that really matters here and maybe nixpkgs specific changes to fix programs. We can overwrite versions if they break. The problem with vendoring is that many upstreams are lazy with updating and security updates take longer than necessary.

> Building a C++ package which vendors some of its header-only libraries is arguably no worse than packages using buildRustPackage, which vendor all their rust dependencies.

That is also a big problem for downstream distros.
