From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] merecat: init at 2.31
Date: Mon, 31 Oct 2022 08:07:46 +0000
Message-ID: <190325.rc1009127813@nixpkgs.nixlore.dev>
In-Reply-To: <190325.rc966271813@nixpkgs.nixlore.dev>
References: <190325@nixpkgs.nixlore.dev> <190325.rc966271813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190325#discussion_r1009127813
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/merecat/default.nix b/pkgs/servers/http/merecat/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "merecat";
> +  version = "2.31";
> +
> +  src = fetchzip {
> +    url = "ftp://ftp.troglobit.com/merecat/merecat-${version}.tar.xz";

> the project itself seems semi-abandonned with the site not working

It isn't, I recently contacted the author

Anyway, I checked the repo and tarball with nix-diff, and since there is no difference between them I moved the ftp url to a comment and changed src to fetchFromGitHub
