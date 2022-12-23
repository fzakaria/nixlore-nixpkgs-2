From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitea: new options and settings refactor
Date: Fri, 23 Dec 2022 20:47:18 +0000
Message-ID: <206179.rc1056642225@nixpkgs.nixlore.dev>
In-Reply-To: <206179.rc1055710901@nixpkgs.nixlore.dev>
References: <206179@nixpkgs.nixlore.dev> <206179.rc1055710901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206179#discussion_r1056642225
X-GitHub-Login: infinisil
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

I don't think it's a good idea to add custom interfaces on top. `pkgs.formats` should ideally just be an extended `lib.generators`. Either we add this splitting idea to `lib.generators` and `pkgs.formats` or neither. Now having the interface for `lib.generators.toINIWithGlobalSection` already decided, it makes most sense to just use the same interface for `pkgs.formats` too.

However I do agree that in a most cases, this splitting idea would enable a much nicer interface. I think it might be okay to have that _if_ we can make sure that we won't run into a situation where we can't represent a configuration. 

This essentially means: Check all the potential options of a whole bunch of programs using INI config files to see if you can find one that uses the same name for a global variable and a section. Maybe there's also an example where global variables are dynamic and can be freely picked, same for section names. You could also automate this by [looking at all INI files on GitHub](https://github.com/search?l=&p=3&q=language%3AINI&type=Code) to see if there's a clash. You might also want to check INI libraries in other programming languages to see how they handle global sections.

We need to be really sure because we'd essentially be redefining the semantics of global sections in the INI format. If we run into an example where NixOS can't represent some configuration in the future, we'd have to give pressure for the authors to change the config names to not clash.
