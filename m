From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Thu, 20 Jun 2024 09:32:37 +0000
Message-ID: <220204.rc1647278407@nixpkgs.nixlore.dev>
In-Reply-To: <220204.rc1631333690@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev> <220204.rc1631333690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#discussion_r1647278407
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10007,20 +10007,30 @@ with pkgs;
>  
>    nodenv = callPackage ../development/tools/nodenv { };
>  
> +  # The NodeJS packages has to be build in 32bit environment if host platform is
> +  # also 32bit because it uses 32bit stubs and links against 32bit OpenSSL. The
> +  # only architecture that generally supports execution of 32bit is x86_64 and
> +  # thus that is the only one handled here.
> +  callPackageNodejs =

>the standard callPackage is publicly available

Yes, because it is a generic public interface while `callPackageNodejs` is an alias used only to build Node.js package. Is there some other use case I’m missing here?
