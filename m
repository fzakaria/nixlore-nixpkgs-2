From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] texlive: generate bin containers from tlpdb
Date: Mon, 10 Apr 2023 19:49:10 +0000
Message-ID: <225503.rc1162031418@nixpkgs.nixlore.dev>
In-Reply-To: <225503.patch.9822bbfc3395@nixpkgs.nixlore.dev>
References: <225503@nixpkgs.nixlore.dev> <225503.patch.9822bbfc3395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225503#discussion_r1162031418
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -39,6 +50,163 @@ let
> [...]
> +        binfiles = lib.subtractLists [ "allec" "kpsepath" "kpsexpand" "man" ] orig.texlive-scripts-extra.binfiles;
> +        # Patch texlinks.sh back to 2015 version;
> +        # otherwise some bin/ links break, e.g. xe(la)tex.
> +        postFixup = ''
> +          patch --verbose -R "$out"/bin/texlinks < '${./texlinks.diff}'
> +          ln -s "$out"/bin/allcm "$out"/bin/allec
> +          ln -s "$out"/bin/kpsetool "$out"/bin/kspepath
> +          ln -s "$out"/bin/kpsetool "$out"/bin/kspexpand

```suggestion
          ln -s "$out"/bin/kpsetool "$out"/bin/kpsepath
          ln -s "$out"/bin/kpsetool "$out"/bin/kpsexpand
```
These also need to be copies unless the behaviour of the wrapper in `combine` is changed
