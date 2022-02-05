From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] php: Update extensions and packages
Date: Sat, 05 Feb 2022 22:45:27 +0000
Message-ID: <158098.rc800106411@nixpkgs.nixlore.dev>
In-Reply-To: <158098.patch.3163feb3a8a4@nixpkgs.nixlore.dev>
References: <158098@nixpkgs.nixlore.dev> <158098.patch.3163feb3a8a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158098#discussion_r800106411
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/redis/default.nix b/pkgs/development/php-packages/redis/default.nix
> @@ -1,10 +1,17 @@
> [...]
> +  version = "5.3.6";
> +in
> +buildPecl {
> +  inherit pname version;
>  
> -  version = "5.3.5";
> -  sha256 = "sha256-1V+lzGmRmJF7or3IJ9pjKtd/AJuiZC0nUEVql22+WYk=";
> +  src = fetchFromGitHub {

As mentioned on Matrix, we typically want to use the upstream’s preferred source distribution, since that is presumably what they test. We have seen many times that switching to a different source introduced subtle issues. Adding pecl source to nixpkgs-update as mentioned by Ryan would probably be preferable.

But I am not against building from Git, as long as the possible downsides are understood. Especially since some upstreams might only use pecl as a legacy option and Git is actually their primary source distribution method. Maybe we should cross-check this with upstream installation instructions.
