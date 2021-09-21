From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: 2.4pre20210908_3c56f62 -> 2.4pre20210922_bcd73eb
Date: Tue, 21 Sep 2021 09:31:54 +0000
Message-ID: <138623.c923804059@nixpkgs.nixlore.dev>
In-Reply-To: <138623@nixpkgs.nixlore.dev>
References: <138623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138623#issuecomment-923804059
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failed update system if using custom buildMachines.
My configuration:
```
  nix = {
    distributedBuilds = true;
    buildMachines = [
      {
        hostName = "aarch64.nixos.community";
        maxJobs = 64;
        sshKey = "/root/.ssh/id_ed2551_aarch64";
        sshUser = "izorkin";
        system = "aarch64-linux";
        supportedFeatures = [ "big-parallel" ];
      }
    ];
  };
```
Checking with this nix versions: 2.4pre20210917_37cc50f and 2.4pre20210908_3c56f62

Build log:
```
...
Failed to find a machine for remote build!
derivation: xmycamdgf2rx7gdhffg022z7pqfv8zkz-curl-7.79.0.drv
required (system, features): (x86_64-linux, )
1 available machines:
(systems, maxjobs, supportedFeatures, mandatoryFeatures)
(aarch64-linux, 64, big-parallel, )
...
Failed to find a machine for remote build!
derivation: dlfvvg65bg8zchn4l2015jylh2fvlbgp-git-2.33.0.drv
required (system, features): (x86_64-linux, )
1 available machines:
(systems, maxjobs, supportedFeatures, mandatoryFeatures)
(aarch64-linux, 64, big-parallel, )
...

```
