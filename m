From: "mawalu" <mawalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --target-host will inherit system from invocation and not target host (flake)
Date: Sat, 24 Dec 2022 15:22:13 +0000
Message-ID: <134952.c1364544729@nixpkgs.nixlore.dev>
In-Reply-To: <134952@nixpkgs.nixlore.dev>
References: <134952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134952#issuecomment-1364544729
X-GitHub-Login: mawalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pyle could you show the config that worked in the end? I'm currently experiencing the same issue even though `nixosConfiugrations` is a top level output in my flake:

Repro example
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-22.05";

  outputs = { self, nixpkgs }:
  {
    nixosConfigurations.golf = nixpkgs.lib.nixosSystem {
      system = "aarch64-linux";
      modules = [ ./golf/configuration.nix ];
    };
  };
}
```

```
$ nixos-rebuild --build-host root@remote --target-host root@remote --flake .#golf switch
error: a 'aarch64-linux' with features {} is required to build '/nix/store/i187zblgxcav4dblgir1xnryrp2zy4ky-nixos-rebuild.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```
