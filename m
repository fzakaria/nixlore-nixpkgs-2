From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ethminer: provide a CUDA-free version
Date: Tue, 27 Apr 2021 17:35:17 +0000
Message-ID: <120588.rc621443655@nixpkgs.nixlore.dev>
In-Reply-To: <120588.rc621209368@nixpkgs.nixlore.dev>
References: <120588@nixpkgs.nixlore.dev> <120588.rc621209368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120588#discussion_r621443655
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -8,29 +9,30 @@
>    boost,
>    makeWrapper,
>    cudatoolkit,
> +  withCuda ? cudatoolkit != null,

I'm not sure what the benefit of that would be?

My way makes it a bit more explicit why cudatoolkit (unfree) is needed. When calling the package from a Nixpkgs which doesn't have unfree packages in it for example, it'd default to a free build which is a useful property I think.
