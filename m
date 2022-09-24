From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: support machine protocol
Date: Sat, 24 Sep 2022 08:02:10 +0000
Message-ID: <191713.rc979192205@nixpkgs.nixlore.dev>
In-Reply-To: <191713.rc978876818@nixpkgs.nixlore.dev>
References: <191713@nixpkgs.nixlore.dev> <191713.rc978876818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191713#discussion_r979192205
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -670,7 +680,7 @@ in
>          concatMapStrings
>            (machine:
>              (concatStringsSep " " ([
> -              "${optionalString (machine.sshUser != null) "${machine.sshUser}@"}${machine.hostName}"
> +              "${machine.protocol}://${optionalString (machine.sshUser != null) "${machine.sshUser}@"}${machine.hostName}"

I'm using a single aarch64 machine for hydra to build armv7l-linux binaries and it only works when I explicitly add localhost to `nix.buildMachines` with `armv7l-linux` in `systems`:
```
nix.buildMachines = [
  { hostName = "localhost";
    systems = [ "aarch64-linux" "armv7l-linux" ] ;
    supportedFeatures = [ "nixos-test" "big-parallel" "benchmark" ];
    maxJobs = 4;
  }
];
```
With this change the `/etc/nix/machines` now contains `ssh://localhost aarch64-linux,armv7l-linux - 4 1 nixos-test,big-parallel,benchmark  -` which doesn't work because ssh keys and stuff is not configured and I have to hack it like this to make hydra happy:
```
environment.etc."nix/machines".text = lib.mkForce "localhost aarch64-linux,armv7l-linux - 4 1 nixos-test,big-parallel,benchmark  -";
nix.buildMachines = [
  { hostName = "localhost";
    systems = [ "aarch64-linux" "armv7l-linux" ] ;
    supportedFeatures = [ "nixos-test" "big-parallel" "benchmark" ];
    maxJobs = 4;
  }
];
```
