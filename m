From: "rrrnld" <rrrnld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sanoid: add options for frequent snapshots of datasets
Date: Sun, 19 Feb 2023 10:35:16 +0000
Message-ID: <143781.c1435951868@nixpkgs.nixlore.dev>
In-Reply-To: <143781@nixpkgs.nixlore.dev>
References: <143781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143781#issuecomment-1435951868
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this as a module via the following snippet and can confirm it works as expected:

``` nix
# in flake outputs 
{
  nixosConfigurations."${hostname}" = lib.nixosSystem {
    modules = [
      ({ ... }: {
        # allow "frequent" setting in sanoid service
        disabledModules = [ "services/backup/sanoid.nix" ];
        imports = [ "${inputs.nixpkgs-sanoid}/nixos/modules/services/backup/sanoid.nix" ];
      })
      # ...
    ];
  };
}
```
