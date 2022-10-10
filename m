From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayqt, qtgreet: init
Date: Mon, 10 Oct 2022 20:09:01 +0000
Message-ID: <195371.rc991608188@nixpkgs.nixlore.dev>
In-Reply-To: <195371.rc991545109@nixpkgs.nixlore.dev>
References: <195371@nixpkgs.nixlore.dev> <195371.rc991545109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195371#discussion_r991608188
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/qtgreet/default.nix b/pkgs/os-specific/linux/qtgreet/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +stdenv.mkDerivation (finalAtrrs: {
> +  pname = "qtgreet";
> +  version = "unstable-2022-01-24"; # Couldn't get 1.0.0 to build
> +
> +  src = fetchFromGitLab {
> +    owner = "marcusbritanicus";
> +    repo = finalAtrrs.pname;

I could, yeah. `finalAttrs` is better however. Recursive attrsets are kind of an anti-pattern.
