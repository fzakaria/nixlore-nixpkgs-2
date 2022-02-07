From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lazy evaluation of types of `listOf oneOf` causes option missing errors when inner types are submodules
Date: Mon, 07 Feb 2022 19:31:41 +0000
Message-ID: <158503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158503
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to write a module, I had need of a tagged type to disambiguate between a list of strings and a list of strings that contain paths, but when I created this type I ran into an issue where the module's check for stray and useless option after configuration flagged one of my inner tagged types as having an stray and undefined option.

```nix
# Example type:
with lib;

foo = types.submodule {
  options = {
    bar = mkOption {
      type = types.str;
    };
  };
};

baz = types.submodule {
  options = {
    words = mkOption {
      quux = (types.nonEmptyListOf types.str);
    };
  };
};

exampleType = types.listOf (types.oneOf [ foo baz ]);
```

Note if `foo` is found first in the type definition list of `exampleType`, then using `[ {bar = "/my/path" } { quux = [ "asdf" ] } ]` will trigger the error "The option `path.to.quux` does not exist." On the other hand if `baz` is found first in the list, then using the same data will trigger the error "The option `path.to.bar` does not exist."

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a type that is similar to the code above
2. Use the type in a `mkOption` definition
3. Attempt to use that option

### Expected behavior
It would be expected that the type would compose such that both submodules are valid and the option missing errors do not occur.

### Additional context
You can find a full example of code that triggers this problem [here](https://github.com/OmnipotentEntity/nixpkgs/commit/71537c4c958e3e56afdbf4da9b3067838437f78d#diff-2aa44113e95508f50ab18ee392bd24b93c731e8a411f2b4e5541d3343bec5c01R38) (It is, however, awful, and I apologize for making you read it.)

Use the following additional module to trigger it:

```nix
{config, pkgs, ...} : {
  config.environment.wordlist = {
    enable = true;
    lists = [
      {
        envVar = "WORDLIST";
        source = "${pkgs.scowl}/share/dict/words.txt";
      }
      {
        envVar = "AUGMENTED_WORDLIST";
        source = [
          { file = "${pkgs.scowl}/share/dict/words.txt"; }
          { words = [ "foo" "bar" "baz" ]; }
        ];
      }
    ];
  };
}
```

### Notify maintainers
@Infinisil @Ma27 @edolstra 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.13, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"nixos-21.05.3957.66d6ec6ed2d, nixos-unstable-21.11pre325810.2deb07f3ac4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158503
