From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmqcc: init at unstable-2021-07-09
Date: Tue, 07 Jun 2022 10:51:58 +0000
Message-ID: <176565.rc891069463@nixpkgs.nixlore.dev>
In-Reply-To: <176565.patch.13712fce0efb@nixpkgs.nixlore.dev>
References: <176565@nixpkgs.nixlore.dev> <176565.patch.13712fce0efb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176565#discussion_r891069463
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gmqcc/default.nix b/pkgs/development/compilers/gmqcc/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ...
> +}:
> +
> +stdenv.mkDerivation rec {
> +    pname = "gmqcc";
> +    version = "unstable-2021-07-09";
> +
> +    src = fetchgit {

Please use `fetchFromGitHub` instead. This will use tarballs inside of the `git clone`, and it is much more efficient in terms of bandwidth usage.
