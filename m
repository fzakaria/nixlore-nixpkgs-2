From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets: fix pygobject issues
Date: Wed, 03 Aug 2022 15:06:03 +0000
Message-ID: <184871.rc936780540@nixpkgs.nixlore.dev>
In-Reply-To: <184871.rc936285487@nixpkgs.nixlore.dev>
References: <184871@nixpkgs.nixlore.dev> <184871.rc936285487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184871#discussion_r936780540
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -63,6 +63,10 @@ python3Packages.buildPythonApplication rec {
>      unidecode
>    ] ++ (concatMap (p: p.propagatedBuildInputs) (attrValues enabledPlugins));
>  
> +  propagatedNativeBuildInputs = [

As I understand it (which is admittedly a fairly limited understanding), `gobject-introspection` needs to be in both `buildInputs` and `nativeBuildInputs` for stuff with `strictDeps = true`, like Python packages (see https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-1131643663 and probably a lot of other mentions in other packages)

If it's supposed to be propagated for `buildInputs` (which seems to be common for Python libraries, but may be an antipattern) then it should probably be propagated for `nativeBuildInputs` too. But I don't think beets is ever used as a library so I'm uncertain whether it actually needs to be propagated by either

I do wonder if it should be propagated by `pygobject` itself instead of by every package that depends on `pygobject`, but that's way above my level and possibly a very bad idea. Things breaking now seems to have started with the last staging-next iteration, but I didn't find an immediately obvious change that started these failures

(If someone more intelligent than me has better info on `pyobject` and `gobject-introspection`, I would definitely appreciate information and/or clarification)
