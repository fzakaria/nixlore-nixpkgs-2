From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] makeWrapperAuto: init (declarative wrappers - RFC0075)
Date: Mon, 08 Nov 2021 16:44:58 +0000
Message-ID: <144722.rc744907088@nixpkgs.nixlore.dev>
In-Reply-To: <144722.rc743736990@nixpkgs.nixlore.dev>
References: <144722@nixpkgs.nixlore.dev> <144722.rc743736990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144722#discussion_r744907088
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -676,6 +676,8 @@ with pkgs;
>    makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = targetPackages.runtimeShell; }; }
>                                ../build-support/setup-hooks/make-wrapper.sh;
>  
> +  makeWrapperAuto = callPackage ../build-support/setup-hooks/make-wrapper-auto { };

I think the part that is unclear is `Auto`... What is automatic about it? (I know what is automatic, but the name isn't saying.) Maybe `declareWrapper` is a better name?
