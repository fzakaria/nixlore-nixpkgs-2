From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 18:36:13 +0000
Message-ID: <149532.rc771853008@nixpkgs.nixlore.dev>
In-Reply-To: <149532.patch.1511e72b75b4@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.patch.1511e72b75b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771853008
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -1,30 +1,53 @@
> [...]
> +
> +  docModules =
> +    let
> +      p = partition canCacheDocs (baseModules ++ extraDocModules);
> +    in
> +      {
> +        lazy = p.right;
> +        eager = p.wrong ++ optionals cfg.nixos.includeAllModules (extraModules ++ modules);

For `includeAllModules`, you'd only have to add the user-provided modules, right? (in addition to `p.wrong`)
