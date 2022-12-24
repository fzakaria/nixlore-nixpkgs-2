From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add --specialisation to nixos-rebuild
Date: Sat, 24 Dec 2022 20:32:46 +0000
Message-ID: <207466.c1364580747@nixpkgs.nixlore.dev>
In-Reply-To: <207466@nixpkgs.nixlore.dev>
References: <207466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207466#issuecomment-1364580747
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you provide with the failed NixOS test so we can maybe help to fix it together?

I've gotten stuck with the basic idea of the test, since it looks like I can't just run `nixos-rebuild switch` there (because VM's `/nix/store` is read-only + it doesn't have any channels configured); I've taken a look at at `nixos/tests/installer.nix` and `nixos/tests/os-prober.nix`, but I've failed to understand the magic that makes them work 😅 

So I guess something very basic could be:
```nix
import ./make-test-python.nix {
  name = "nixos-rebuild";

  nodes =  {
    machine = { ... }: {
      # 
    };
  };

  testScript = ''
    machine.wait_for_unit("default.target")

    # TODO create /etc/configuration.nix (+ hardward-configuration.nix?) with
    #      multiple specializations; make following work:
    machine.succeed("nixos-rebuild switch --specialisation-name foo")
  '';
}
```
