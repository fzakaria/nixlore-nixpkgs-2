From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raider: init at 1.3.1
Date: Wed, 28 Dec 2022 19:35:43 +0000
Message-ID: <208136.rc1058551735@nixpkgs.nixlore.dev>
In-Reply-To: <208136.patch.2e20851982d6@nixpkgs.nixlore.dev>
References: <208136@nixpkgs.nixlore.dev> <208136.patch.2e20851982d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208136#discussion_r1058551735
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/raider/default.nix b/pkgs/applications/misc/raider/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "raider";
> +  version = "1.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "ADBeveridge";
> +    repo = finalAttrs.pname;

It probably does not make much sense to couple the repo name to `pname`. If `pname` is changed in an overlay, we would not want to break the source URL.
