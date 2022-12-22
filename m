From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Thu, 22 Dec 2022 22:04:11 +0000
Message-ID: <206179.rc1055891214@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1055710901@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1055710901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1055891214
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -131,8 +141,20 @@ rec {
> [...]
> +        filterSections = keepAttrs: lib.filterAttrs (_: val: lib.isAttrs val == keepAttrs) transformedValue;
> +
> +        genArgs = (removeAttrs args ["globalSection" "listToValue"]);
> +      in
> +        if globalSection then
> +          lib.generators.toINIWithGlobalSection genArgs {
> +            globalSection = filterSections false;
> +            sections = filterSections true;

I hadn't thought of that limitation, thanks for the links.

I do think forcing the NixOS config to split the global and other sections would not be a nice user experience and want to avoid that.  
What do you think of having:
- `formats.ini`: `withGlobalSection` that splits `value` into `globalSection` and `sections` itself (opt-in of course)
- `formats.iniWithGlobalSection` that takes an attr with explicit `globalSection` and `section`, just like `generators.toINIWithGlobalSection`

`ini` would be the most common use case: you can't represent all potential configs, but anyways most software doesn't need to represent that edge case, so it's fine.  
`iniWithGlobalSection` would be used when you actually need to support that edge case.

If you don't think that's a good idea, then I can always implement the `settings` splitting in the `gitea` module (would also need to change the `settings` type to not rely on `(formats.ini {}).type`).
I think it'd be nice not to have to do that in every module, but up to you, I just want to merge my changes to Gitea 😄
