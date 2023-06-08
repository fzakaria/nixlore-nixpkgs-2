From: "tbaggaley" <tbaggaley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperscan: 5.4.0 -> 5.4.2
Date: Thu, 08 Jun 2023 10:00:25 +0000
Message-ID: <236604.rc1222757240@nixpkgs.nixlore.dev>
In-Reply-To: <236604.rc1222739691@nixpkgs.nixlore.dev>
References: <236604@nixpkgs.nixlore.dev> <236604.rc1222739691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236604#discussion_r1222757240
X-GitHub-Login: tbaggaley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyperscan/default.nix b/pkgs/development/libraries/hyperscan/default.nix
> @@ -9,25 +9,22 @@
> [...]
> +  version = "5.4.2";
>  
>    src = fetchFromGitHub {
>      owner = "intel";
> -    repo = pname;
> -    sha256 = "sha256-AJAjaXVnGqIlMk+gb6lpTLUdZr8nxn2XSW4fj6j/cmk=";
> -    rev = "v${version}";
> +    repo = finalAttrs.pname;

Thanks, that makes sense. I can't see anything else doing it in nixpkgs, but would it make sense to have both `hash` and `version` overridable (e.g. from `finalAttrs`)? Having just `version` overridable means you could change the version - but that'd be fruitless without changing the hash too.  

Or is the intention here just to side-step `rec` without allowing other packages to directly specify custom versions, etc.?

(I've pushed the `pname` change regardless - cheers!)
