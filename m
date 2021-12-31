From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost-desktop: 4.6.2 -> 5.0.3
Date: Fri, 31 Dec 2021 08:34:46 +0000
Message-ID: <144266.rc776954546@nixpkgs.nixlore.dev>
In-Reply-To: <144266.patch.f13b40ab4eec@nixpkgs.nixlore.dev>
References: <144266@nixpkgs.nixlore.dev> <144266.patch.f13b40ab4eec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144266#discussion_r776954546
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
> @@ -1,105 +1,91 @@
> [...]
> +  inherit (stdenv.hostPlatform) system;
> +
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchurl (srcs."${stdenv.hostPlatform.system}" or (throw "Unsupported system ${system}"));

I am not too experienced with nix, so forgive me if this is a stupid question: Couldn't `${stdenv.hostPlatform.system}` be replaced with `${system}` (just for readability)?
