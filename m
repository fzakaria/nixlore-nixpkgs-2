From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Thu, 14 Apr 2022 21:07:34 +0000
Message-ID: <165477.rc850805172@nixpkgs.nixlore.dev>
In-Reply-To: <165477.rc849296005@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev> <165477.rc849296005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#discussion_r850805172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dcm2niix/default.nix b/pkgs/applications/science/biology/dcm2niix/default.nix
> @@ -1,10 +1,24 @@
> [...]
> +, withCloudflareZlib ? true
>  }:
>  
> +let
> +  cloudflareZlib = fetchFromGitHub {
> +    owner = "ningfei";
> +    repo = "zlib";
> +    rev = "gcc.amd64";

> Is this a Nixpkgs contribution policy?

I don't know but as soon as someone pushes to that branch the has is wrong which is not a reproducible build in any way.

> I want the Nix package build to fail as a prompt to update the hash.

Thats not how packages are supposed to work. We use update scripts and bots for this.
