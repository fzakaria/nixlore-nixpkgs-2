From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ombi: init at 4.0.1292
Date: Tue, 30 Mar 2021 08:43:34 +0000
Message-ID: <117946.rc603900527@nixpkgs.nixlore.dev>
In-Reply-To: <117946.rc603892669@nixpkgs.nixlore.dev>
References: <117946@nixpkgs.nixlore.dev> <117946.rc603892669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117946#discussion_r603900527
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ombi/default.nix b/pkgs/servers/ombi/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  dynamicLinker = stdenv.cc.bintools.dynamicLinker;
> +
> +in stdenv.mkDerivation rec {
> +  pname = "ombi";
> +  version = "4.0.1292";
> +
> +  sourceRoot = ".";

If I don't do that it complains that there are multiple directories unpacked and exits. I think by default it tries to switch to the parent directory from the archive, but since Ombi releases don't have one it can't find it.
