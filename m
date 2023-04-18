From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umlet: 15.0.0 -> 15.1.0
Date: Tue, 18 Apr 2023 15:44:46 +0000
Message-ID: <225177.rc1170233967@nixpkgs.nixlore.dev>
In-Reply-To: <225177.rc1160902597@nixpkgs.nixlore.dev>
References: <225177@nixpkgs.nixlore.dev> <225177.rc1160902597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225177#discussion_r1170233967
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/umlet/default.nix b/pkgs/tools/misc/umlet/default.nix
> @@ -1,16 +1,16 @@
> [...]
>    src = fetchurl {
> -    url = "https://www.umlet.com/umlet_${major}_${minor}/umlet-standalone-${version}.zip";
> -    sha256 = "sha256-gdvhqYGyrFuQhhrkF26wXb3TQLRCLm59/uSxTPmHdAE=";
> +    # NOTE: The download URL breaks consistency - sometimes w/ patch versions
> +    # and sometimes w/o. Furthermore, for 15.1.0 they moved everything to the
> +    # new /download subfolder.
> +    # As releases are very rarely, just modify it by hand..
> +    url = "https://www.umlet.com/download/umlet_15_1/umlet-standalone-15.1.zip";

That might be a good idea. However, for the moment I would just let it be and proceed with this if this happens again.
