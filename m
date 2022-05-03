From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doc: add instructions to rename a package
Date: Tue, 03 May 2022 12:47:41 +0000
Message-ID: <142873.c1116059408@nixpkgs.nixlore.dev>
In-Reply-To: <142873@nixpkgs.nixlore.dev>
References: <142873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142873#issuecomment-1116059408
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For renaming modules there exist `mkRenamedOptionModule` which prints a warning like this in a `nixos-rebuild`:
```
trace: warning: The option `fonts.enableFontDir' defined in `/root/nixos/services/fonts' has been renamed to `fonts.fontDir.enable'.
```
that is a good user experience since it continues to work, but they are warned that they should update their config.

We need something similar for packages!

The code of `mkRenamedOptionModule`:
```
/* Return a module that causes a warning to be shown if the
   specified "from" option is defined; the defined value is however
   forwarded to the "to" option. This can be used to rename options
   while providing backward compatibility. For example,

     mkRenamedOptionModule [ "boot" "copyKernels" ] [ "boot" "loader" "grub" "copyKernels" ]

   forwards any definitions of boot.copyKernels to
   boot.loader.grub.copyKernels while printing a warning.

   This also copies over the priority from the aliased option to the
   non-aliased option.
*/
mkRenamedOptionModule = from: to: doRename {
  inherit from to;
  visible = false;
  warn = true;
  use = builtins.trace "Obsolete option `${showOption from}' is used. It was renamed to `${showOption to}'.";
};

mkRenamedOptionModuleWith = {
  /* Old option path as list of strings. */
  from,
  /* New option path as list of strings. */
  to,

  /*
    Release number of the first release that contains the rename, ignoring backports.
    Set it to the upcoming release, matching the nixpkgs/.version file.
  */
  sinceRelease,

}: doRename {
  inherit from to;
  visible = false;
  warn = lib.isInOldestRelease sinceRelease;
  use = lib.warnIf (lib.isInOldestRelease sinceRelease)
    "Obsolete option `${showOption from}' is used. It was renamed to `${showOption to}'.";
};

doRename = { from, to, visible, warn, use, withPriority ? true }:
  { config, options, ... }:
  let
    fromOpt = getAttrFromPath from options;
    toOf = attrByPath to
      (abort "Renaming error: option `${showOption to}' does not exist.");
    toType = let opt = attrByPath to {} options; in opt.type or (types.submodule {});
  in
  {
    options = setAttrByPath from (mkOption {
      inherit visible;
      description = "Alias of <option>${showOption to}</option>.";
      apply = x: use (toOf config);
    } // optionalAttrs (toType != null) {
      type = toType;
    });
    config = mkMerge [
      {
        warnings = optional (warn && fromOpt.isDefined)
          "The option `${showOption from}' defined in ${showFiles fromOpt.files} has been renamed to `${showOption to}'.";
      }
      (if withPriority
        then mkAliasAndWrapDefsWithPriority (setAttrByPath to) fromOpt
        else mkAliasAndWrapDefinitions (setAttrByPath to) fromOpt)
    ];
  };
```
So here is some unfinished code:
```
/*

example:

mkRenamedPackage piwik matomo; # added 2018-01-16

*/
mkRenamedPackage = from: to: {
  inherit from to;
  visible = false;
  warnings = "The package `${from}' defined in ${showFiles fromOpt.files} was renamed to `${to}'. Please use the new name.";
  from = to;
};
```
Can someone complete it? I'm not experienced enough with nixlang for it.
