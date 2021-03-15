From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpm2targz: init at 2021.03.16
Date: Mon, 15 Mar 2021 23:26:39 +0000
Message-ID: <116469.rc594757812@nixpkgs.nixlore.dev>
In-Reply-To: <116469.rc594729373@nixpkgs.nixlore.dev>
References: <116469@nixpkgs.nixlore.dev> <116469.rc594729373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116469#discussion_r594757812
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/rpm2targz/default.nix b/pkgs/tools/archivers/rpm2targz/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://gentoo/distfiles/c0/${pname}-${version}.tar.xz";
> +    sha256 = "Qye33TC/VeRzGYREuSACliSUjiSvV17f+c5Gbc1AdeA=";
> +  };
> +
> +  patches = [
> +    ./rpm2targz-9.0.0.5g-add-zstd-support.patch
> +    ./rpm2targz-9.0.0.5g-add-zstd-support-2.patch

The first change is directly from the gentoo repo, it would be gone if the gentoo repo changes, and is afaik not even present inside of the "gentoo/proj/rpm2targz" repository. The second patch is adjusted and included by myself, to make the tool more symmetrical in regards to zstd.

I could however (and probably will, but it might take a while) contact the maintainer of the Gentoo fork, https://wiki.gentoo.org/wiki/User:Vapier, and ask for inclusion of the patches in the Gentoo fork repo.
