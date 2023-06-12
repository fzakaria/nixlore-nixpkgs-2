From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/top-level: change extraDependencies from packages to paths
Date: Mon, 12 Jun 2023 10:45:38 +0000
Message-ID: <237259.rc1226462427@nixpkgs.nixlore.dev>
In-Reply-To: <237259.patch.0179d9f7e608@nixpkgs.nixlore.dev>
References: <237259@nixpkgs.nixlore.dev> <237259.patch.0179d9f7e608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237259#discussion_r1226462427
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -260,10 +260,10 @@ in
>      };
>  
>      system.extraDependencies = mkOption {
> -      type = types.listOf types.package;
> +      type = types.listOf types.path;

Wouldn't this allow values like `"/var"`? I think we should keep making sure they're in the store at least.
