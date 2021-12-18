From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 16:59:23 +0000
Message-ID: <149532.rc771844375@nixpkgs.nixlore.dev>
In-Reply-To: <149532.patch.1301bdb185c4@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.patch.1301bdb185c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771844375
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/qt5.nix b/nixos/modules/config/qt5.nix
> @@ -101,4 +101,6 @@ in
>      environment.systemPackages = packages;
>  
>    };
> +
> +  meta.buildDocsInSandbox = false;

I think it would be great if all these had a comment to go along with them to denote why exactly they can't be built in the sandbox. Then, if anything changes down the road and somebody realizes "well, this comment has been resolved / this comment is now obviously false", it can be removed, instead of just cargo-culting.
