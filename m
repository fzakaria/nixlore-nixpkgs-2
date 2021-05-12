From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openconnect-head: init at 2021-05-05
Date: Wed, 12 May 2021 15:53:06 +0000
Message-ID: <122617.rc631170771@nixpkgs.nixlore.dev>
In-Reply-To: <122617.patch.61f556a60b2a@nixpkgs.nixlore.dev>
References: <122617@nixpkgs.nixlore.dev> <122617.patch.61f556a60b2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122617#discussion_r631170771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -9,15 +24,20 @@ let vpnc = fetchgit {
> [...]
> +  pname = "openconnect${lib.optionalString head "-head"}";
> +  version = if head then "2021-05-05" else "8.10";
> +
> +  src =
> +    if head then fetchFromGitLab {
> +      owner = "openconnect";
> +      repo = "openconnect";
> +      rev = "684f6db1aef78e61e01f511c728bf658c30b9114";

That rev does not exist https://github.com/openconnect/openconnect/commit/684f6db1aef78e61e01f511c728bf658c30b9114
