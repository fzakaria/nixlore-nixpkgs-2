From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] lib.simpleOptions: new function to simplify options declaration
Date: Tue, 30 May 2023 11:37:05 +0000
Message-ID: <234990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234990
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

**Summary**

Declarative options function to make easier define new options.

**Motivation**

Inspired by Eelco Dolstra talk of NixCon 2020¹ and @DavHau pkgs-modules² project and my own user experince, I could say that modules are fun but define new options aren't. And maybe is the reason for some `extraOptions`, lack of typing in NixOS Modules³.

**Detailed design**

Define a new fluent interface for options definition where no function call is required for most common cases (type, listOf, attrsOf, options).

The logic is:
- if it has `attrsOf`, is attrOf
```nix
lib.simpleOptions {
  options.FOO.attrsOf  = types.str;
} == {
  options.FOO.type     = types.attrsOf types.str;
}
```
- if it has `listOf`, is listOf
 ```nix
lib.simpleOptions {
  options.BAR.listOf    = types.str;
} == {
  options.BAR.type      = types.listOf types.str;
}
```
- if it has `options`, is a submodule:
```nix
lib.simpleOptions {
  options.EGGS.options.SPAM.type = types.str;
} == {
  options.EGGS.SPAM.type         = types.str;
} == {
  options.EGGS.type = submodule { options.SPAM.type = types.str; };
}
```
- or else `type` is required
```nix
lib.simpleOptions {
  options.TICO-TICO.type        = types.str;
} == {
  options.TICO-TICO.type        = types.str;
}
```
Create a helper function that translates this new (experimental) interface so no initial retro compatibility problem (except function not available) is created.

It looks not so different unless we add some nested example like options of attrs of options of list of string
```nix
lib.simpleOptions {
  options.FOO.attrsOf.options.BAR.listOf        = types.str;
} == {
  options.FOO.type = types.attrsOf ( types.submodule { options.BAR.type = types.listOf types.str; } );
}
```
**Example**:
This code (current way)
```nix
{ lib, ...}:
let
  Node = lib.types.submodule {
    options.tags = lib.mkOption {
      type        = lib.types.listOf lib.types.str;
      example     = ["logstash"];
      default     = [];
      description = "Define the tags of this node in the project cluster";
    };
  };
  env = lib.mkOption {
    type        = lib.types.attrsOf Node;
    default     = {};
    example     = { logstash01 = { tags = ["logstash"]; }; };
    description = "nodes of this environment";
  };

  Project = lib.types.submodule {
    options.git  = lib.mkOption {
      default     = "";
      type        = lib.types.str;
      example     = "https://github.com/DavHau";
      description = "git project url";
    };
    options.desc = lib.mkOption {
      default     = "";
      type        = lib.types.str;
      example     = "Elastic stack config files";
      description = "Description of the project";
    };
    options.docs = lib.mkOption {
      default     = "";
      type        = lib.types.str;
      example     = "https://google.com";
      description = "url of main documentations";
    };
    options.dev = env;
    options.prd = env;
  };
in
{
  options.project = lib.mkOption {
    type        = lib.types.attrsOf Project;
    default     = {};
    example     = { elk.desc = "elastic stack"; elk.dev.logstash01.tags = ["logstash"]; };
    description = "Information about our git projects";
  };
}
```
After proposed solution could be like this:
```nix
{lib, ...}:
let
  env.default      = {};
  env.example      = { logstash01 = { tags = ["logstash"]; }; };
  env.description  = "nodes of this environment";
  env.attrsOf.options.tags.listOf      = lib.types.str;
  env.attrsOf.options.tags.example     = ["logstash"];
  env.attrsOf.options.tags.default     = [];
  env.attrsOf.options.tags.description = "Define the tags of this node in the project cluster";
in
{
  options.project.default     = {};
  options.project.example     = { elk.desc = "elastic stack"; elk.dev.logstash01.tags = ["logstash"]; };
  options.project.description = "Information about our git projects";
  options.project.attrsOf.options = {
    git.default      = "";
    git.type         = lib.types.str;
    git.example      = "https://github.com/DavHau/pkgs-modules";
    git.description  = "git project url";
    desc.default     = "";
    desc.type        = lib.types.str;
    desc.example     = "Elastic stack config files";
    desc.description = "Description of the project";
    docs.default     = "";
    docs.type        = lib.types.str;
    docs.example     = "https://google.com";
    docs.description = "url of main documentations";
    dev = env;
    prd = env;
  };
}
```
**Drawbacks**

"I think the module system already has too much syntax sugar. Every time you add syntax sugar, you introduce at least one corner case." - @roberth

"Furthermore, you obfuscate the original data model. You might flatten the very start of the learning curve, but a newcomer will have learned the wrong thing, and still needs to learn the original syntax before they become proficient." - @roberth

**Alternatives**

- Implement a [nickel-nix](https://github.com/nickel-lang/nickel-nix) modules translator.
- Create a stand alone project to mature the idea and documentation

**Future work**

Should we have other types like `oneOf`, `nullOr`

**TODO**:

- [X] Configure tests
- [ ] Documentation
- [ ] Format code

¹. https://www.youtube.com/watch?v=dTd499Y31ig
². https://github.com/DavHau/pkgs-modules/issues/1
³. https://discourse.nixos.org/t/nixpkgs-nixos-is-an-expert-system-database/671/7

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

edit: I edited it so many times that I lost the count :-D

---
GitHub: https://github.com/NixOS/nixpkgs/pull/234990
base-commit: 93ebabefb2108e7cb849d8eac9ab938dd02b6a11
