From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.importApply: init
Date: Fri, 22 Sep 2023 12:05:19 +0000
Message-ID: <230588.c1731304858@nixpkgs.nixlore.dev>
In-Reply-To: <230588@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588#issuecomment-1731304858
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I think I get it now, but I believe it can be explained with just some code:

This is okay:
```nix
let
  # Any variable in scope
  foo = "foo";
in
# Any module evaluation
evalModules {
  modules = [{
    imports = [
      # Pass the local `foo` variable into the module
      # Just as if the module was inlined
      (lib.importApply ./module.nix foo)
    ];
  }];
}
```

This is not okay:
```nix
let
  list = [ "foo" "bar" ];
in
# Any module evaluation
evalModules {
  modules = [{
    # Generate a module for each list element
    imports = map (lib.importApply ./module.nix) list
  }];
}
```

The former makes sense as seems justified as a use case, only the second is the anti-pattern. Did I get that right?
