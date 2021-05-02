From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Sun, 02 May 2021 14:03:35 +0000
Message-ID: <121425.c830814648@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#issuecomment-830814648
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here an example on how packages could be fetched for multiple different platforms.
This will produce the same result, no matter which system is used as a build host.
If the `onlyBinary` flag is removed, evaluation will throw an error for all foreign target systems.
```nix
let
  pkgs = import <nixpkgs> {};
  systems = {
    aarch64-linux = "sha256-o+wb3mIQCe2ZTKHAhGGZGB0BafuWyj8URK4UkKLc84w=";
    x86_64-linux = "sha256-VFnSMol5/HL/fzWIw/HgOXyIETLraw0RPnyC1+L47D4=";
    x86_64-darwin = "sha256-O0mHqiCNXx947dz36HrqEeRxRoQZAggG9LeSvAbbQng=";
  };
  sources = pkgs.lib.mapAttrs (targetSystem: outputHash:
    pkgs.python38.pkgs.fetchPythonRequirements {
      inherit targetSystem outputHash;
      requirements = [ "scipy" ];
      maxDate = 1619935837;
      onlyBinary = true;
    }
  ) systems;
in
[
  sources.aarch64-linux
  sources.x86_64-linux
  sources.x86_64-darwin
]
```
