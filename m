From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-remapper: 1.4.2 -> 1.5.0
Date: Sat, 01 Oct 2022 18:50:31 +0000
Message-ID: <191967.rc985132431@nixpkgs.nixlore.dev>
In-Reply-To: <191967.patch.cb27f2cf3299@nixpkgs.nixlore.dev>
References: <191967@nixpkgs.nixlore.dev> <191967.patch.cb27f2cf3299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191967#discussion_r985132431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/input-remapper/default.nix b/pkgs/tools/inputmethods/input-remapper/default.nix
> @@ -161,4 +150,14 @@ buildPythonApplication {
> [...]
> -}
> +}).overrideAttrs (final: prev: {
> +  # Set in an override as buildPythonApplication doesn't yet support
> +  # the `final:` arg yet from #119942 'overlay style overridable recursive attributes'
> +  # this ensures the rev matches the input src's rev after overriding
> +  # See https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293/7 for more
> +  # discussion
> +  prePatch = (prev.prePatch or "") + ''

```suggestion
  postPatch = prev.postPatch or "" + ''
```
