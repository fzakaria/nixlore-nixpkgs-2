From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 18 Apr 2023 06:41:36 +0000
Message-ID: <225513.c1512524229@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1512524229
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you would mind adding a toggle for it (it seems to very cumbersome to do via overrides as there I don't have access to the depotAndProject) and for me this was necessary to get IJulia working inside a project (it seems it did not like to have the kernel.json (for jupyter) with one IJulia and then use a local IJulia. Also I had the feeling it needed to precompile less, but I did not test this thorougly (e.g. I did not delete $HOME/.julia). 

To check that it definitely does something you can create a project with a package missing that you have installed via nix and then run julia and without the loadpath "using MissingPackage" will not work but with the load path it would work.

To get local packages to work reliably one can use something like
```
let julia = juliaWithPackages ... ;
in buildFHSUserEnv {
  name = "julia";
  targetPkgs = pkgs: [ julia ];
  profile = ''
    export JULIA_LOAD_PATH=''${JULIA_LOAD_PATH-'@:${julia.projectAndDepot}/project/Project.toml:@v#.#:@stdlib'}
  '';
  runScript = "${julia}/bin/julia";
  passthru = {
    julia-unwrapped = julia;
    inherit (julia) meta version;
  };;
}
```

EDIT: added profile setting the julia depot path, I think as this works as well and using local packages would make the FHS user env necessary most of the time anyway, you probably do not need to add the load path to the julia package itself.
