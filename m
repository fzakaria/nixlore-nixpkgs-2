From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meteor: 1.12 -> 2.7.3
Date: Thu, 18 Aug 2022 00:01:10 +0000
Message-ID: <184931.rc948538960@nixpkgs.nixlore.dev>
In-Reply-To: <184931.patch.f76b359e4a55@nixpkgs.nixlore.dev>
References: <184931@nixpkgs.nixlore.dev> <184931.patch.f76b359e4a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184931#discussion_r948538960
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/meteor/default.nix b/pkgs/servers/meteor/default.nix
> @@ -59,36 +59,36 @@ stdenv.mkDerivation {
> [...]
> -      popd
> -      substituteInPlace $out/tools/cli/main.js \
> -        --replace "@INTERPRETER@" "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> -        --replace "@RPATH@" "${lib.makeLibraryPath [ stdenv.cc.cc zlib ]}" \
> -        --replace "@PATCHELF@" "${patchelf}/bin/patchelf"
> -
> -      # Patch node.
> +    # Patch Meteor to dynamically fixup shebangs and ELF metadata where

I suggest making this part a separate commit for two reasons:

1. It eases the review of the portion of this PR that is germane to the update of Meteor. I ended up formatting both the old and new versions of this file and running a diff session to be certain that this part didn't contain any relevant changes.
2. Formatting changes can be distracting when running `git blame`. By making this part a separate commit and registering the commit hash (in a third commit) in the `.git-blame-ignore-revs` file in the project root, then after setting up the local git config with `git config blame.ignoreRevsFile .git-blame-ignore-revs`, `git blame` will not report this commit. `git blame` is smart enough to do the right thing when the history has merge commits: provided the `.git-blame-ignore-revs` file contains the hashes of the constituent non-merge commits, it will properly sniff out and ignore those commits.
