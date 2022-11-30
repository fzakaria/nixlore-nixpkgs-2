From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: change substituteInPlace invocation to an aligning patch
Date: Wed, 30 Nov 2022 11:14:18 +0000
Message-ID: <203642.rc1035840131@nixpkgs.nixlore.dev>
In-Reply-To: <203642.rc1035459328@nixpkgs.nixlore.dev>
References: <203642@nixpkgs.nixlore.dev> <203642.rc1035459328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203642#discussion_r1035840131
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -67,7 +67,29 @@ let emacs = (if withMacport then llvmPackages_6.stdenv else stdenv).mkDerivation
> [...]
> -  patches = patches fetchpatch;
> +  patches = patches fetchpatch ++
> +            lib.optionals nativeComp
> +              [
> +                (substituteAll {
> +                  src = let majorVersionStr = lib.versions.major version;
> +                        in
> +                          if lib.versionOlder version "29" || (lib.stringLength majorVersionStr == 8 && lib.versionOlder version < "20221003")

I see, you are right! I remember it was set to `false` at some point, but it was changed a [few months ago](https://github.com/NixOS/nixpkgs/commit/54e795706d9fa90004ed1274af639a717f04a2aa). We should remove `srcRepo` since it's not effectively used.

IMHO we can leave out the `(lib.stringLength majorVersionStr == 8 && lib.versionOlder version "20221003")` part because it _only_ affects the `emacsGit` overlay and it will become dead code and difficult of maintain. But if you still want to keep it, please add a comment about it.

Besides that, LGTM.  Since this PR was closed, please open another PR and ping me and I'll merge it as soon as possible.
