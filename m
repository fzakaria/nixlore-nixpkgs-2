From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 10 Apr 2023 15:37:35 +0000
Message-ID: <197547.rc1161827482@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1158936066@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1158936066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1161827482
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -256,6 +256,7 @@ rec {
>  
>        merged =
>          let collected = collectModules
> +          specialArgs.class or null

It is cheap for the general case of having no class; most submodules don't.
Having this in the module arguments allows modules to adapt to the class they're loaded into, which seems useful.
