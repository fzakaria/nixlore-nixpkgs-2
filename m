From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tango-controls: init at 9.4.2
Date: Fri, 01 Sep 2023 06:06:29 +0000
Message-ID: <247936.rc1312609001@nixpkgs.nixlore.dev>
In-Reply-To: <247936.rc1312471756@nixpkgs.nixlore.dev>
References: <247936@nixpkgs.nixlore.dev> <247936.rc1312471756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247936#discussion_r1312609001
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/tango-controls/default.nix b/pkgs/applications/system/tango-controls/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    hardeningDisable = [ "format" ];
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "tango-controls";
> +  version = "9.4.2";
> +
> +  src = fetchurl {

Very good question! The thing about tango-controls is that it's assembled from a lot of components, all in different repositories: [starter](https://gitlab.com/tango-controls/starter), [cpptango](https://gitlab.com/tango-controls/cppTango), [tango-database](https://gitlab.com/tango-controls/TangoDatabase), ...

The `TangoSourceDistribution` repository contains an `ant` build script to clone all these repositories and build them. It also contains a package (the tarball that I download here) that has all these repositories with the proper versions (!) pre-cloned, so building is _much_ easier.

Edit: you know what, I'll make this PR into a draft again and try to package these components individually.
