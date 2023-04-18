From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.buildDunePackage: Drop support for useDune2
Date: Tue, 18 Apr 2023 06:42:21 +0000
Message-ID: <225044.rc1169564540@nixpkgs.nixlore.dev>
In-Reply-To: <225044.rc1169541357@nixpkgs.nixlore.dev>
References: <225044@nixpkgs.nixlore.dev> <225044.rc1169541357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225044#discussion_r1169564540
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -3,7 +3,15 @@
> [...]
> +    args.duneVersion or (
> +        if builtins.hasAttr "useDune2" args then
> +          if args.useDune2 or true then
> +            builtins.trace "`useDune2 = true` is deprecated please consider removing it in ${pname}." builtins.trace "Dune is know to be retro-compatible, you can set duneVersion = \"2\" if breakage occur" "2"
> +          else
> +            builtins.trace "`useDune2 = false` is deprecated please consider replacing it in ${pname} with duneVersion = \"1\"" "1"
> +        else "2"
> +      ); in

I thought on warn user a bit of time before actually removing. So you want I fail silently in case they did useDune2 = false because dune2 doesn't build ?
