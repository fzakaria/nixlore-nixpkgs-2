From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: 2.36.1 -> 2.36.2
Date: Sat, 03 Apr 2021 18:47:36 +0000
Message-ID: <117741.rc606697095@nixpkgs.nixlore.dev>
In-Reply-To: <117741.rc606412985@nixpkgs.nixlore.dev>
References: <117741@nixpkgs.nixlore.dev> <117741.rc606412985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117741#discussion_r606697095
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -71,6 +66,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://www.kernel.org/pub/linux/utils/util-linux/";
>      description = "A set of system utilities for Linux";
> +    changelog = "https://mirrors.edge.kernel.org/pub/linux/utils/util-linux/v${lib.versions.majorMinor version}/v${version}-ReleaseNotes";
>      license = licenses.gpl2; # also contains parts under more permissive licenses

https://git.kernel.org/pub/scm/utils/util-linux/util-linux.git/tree/README.licensing

So this should probably be something like `with licenses; [ gpl2Only gpl2Plus gpl3Plus lgpl21Plus bsd3 publicDomain ];` and I don't think we have anything for "BSD 4-Clause University of California-Specific", so idk what to do about that?

Should I add that?
