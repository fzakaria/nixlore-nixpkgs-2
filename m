From: "rbreslow" <rbreslow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Thu, 14 Apr 2022 14:32:36 +0000
Message-ID: <165477.rc850507938@nixpkgs.nixlore.dev>
In-Reply-To: <165477.rc849296005@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev> <165477.rc849296005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#discussion_r850507938
X-GitHub-Login: rbreslow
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

> We can't track a branch.

Is this a Nixpkgs contribution policy? 

> As soon as a commit is pushed there the hash is wrong.

Yes, I know this. However, the upstream project also pulls the latest commit from the `gcc.amd64` branch. So if there is an update to that branch, I want the Nix package build to fail as a prompt to update the hash. That way, we'll stay in sync with the upstream version of the dependency.

Before I proceed with any changes, please share your thoughts on this @SuperSandro2000.
