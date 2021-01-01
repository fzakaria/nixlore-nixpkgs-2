From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Fri, 01 Jan 2021 13:02:29 +0000
Message-ID: <108032.rc550766690@nixpkgs.nixlore.dev>
In-Reply-To: <108032.rc550501341@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev> <108032.rc550501341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#discussion_r550766690
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -160,6 +160,63 @@ stdenv.mkDerivation {
>        --replace \
>        "find_program('objcopy'" \
>        "find_program('${stdenv.cc.bintools.targetPrefix}objcopy'"
> +  '' + (let
> +
> +    # To get a list of dynamically loaded libraries issue something like
> +    # `grep -ri 'dlopen("lib' $src` and update the below list.
> +    dlopenLibs = [

> The problem with $buildInputs is that some of them do not have a lib folder but only declare their libs via some file in nix-support. Then you'll have to distinguish between runtime and build time dependencies (think cross compilation) and walk the tree recursively. You are basically replicating stdenv's code for findInputs. This was my first approach but would end up being a lot more bash code than I actually would like to have in this derivation.

Fair enough.  This really gives me the feeling that having this source-code transformation is something that's useful to add to `stdenv`. I think it makes other applications using `dlopen` more pure too.

But that's for another PR.  

Do we want to do anything about override-ability? Or do we  consider that out of scope for now?
