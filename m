From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib/types.nix: listOf.check needs to check the elements
Date: Thu, 19 May 2022 23:08:06 +0000
Message-ID: <173568.c1132285125@nixpkgs.nixlore.dev>
In-Reply-To: <173568@nixpkgs.nixlore.dev>
References: <173568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173568#issuecomment-1132285125
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The error message produced by `nix-instantiate --eval --strict` seems totally justified to me. After all, `{ _type = "if"; ... }` is an attrset, not a string.

Or is it? As above, the result before this PR is a `{ foo = [ "test" ]; }` and with these latest changes you can still plausibly mess up:
```nix
((import ./lib).evalModules {
  modules = [
    ({ lib, ... }: {

      options.foo = lib.mkOption {
        type = lib.types.listOf lib.types.str;
      };

      config.foo = [
        (lib.mkIf true "test")
        "this is okay"
        "but the next one won't be:"
        (lib.mkIf true { oopsie = "doopsie"; }) # <-- added this
      ];
    })
  ];
}).config
```
```nix
#ckie@cookiemonster ~/git/nixpkgs -> nix-instantiate --eval --strict types.nix
 error: A definition for option `foo.[definition 1-entry 4]' is not of type `string'. Definition values:
        - In `<unknown-file>':
            {
              oopsie = "doopsie";
            }
#(use '--show-trace' to show detailed location information)
```
I expected it to evaluate fine and show it in the list but it didn't. I am very confused at why it is now actually evaluating the `mkIf`. Very weird but I am too tired right now to debug this.
