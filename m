From: "grindhold" <grindhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: images for nixos-containers / making nixos-containers mass-deployable
Date: Sat, 08 Jul 2023 11:22:08 +0000
Message-ID: <242253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242253
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Providing many similar nixos containers takes much ram because everytime a container is deployed, the whole system configuration has to be evaluated.

### Steps To Reproduce
Steps to reproduce the behavior:
1. make 100 nixos-containers
2. deploy them
3. watch your ram rise and enjoy your OOM

### Expected behavior
I suggest that nixos provides a mechanism to build an image off of a containerdefinition that is easily pluggable into nixos-containers.

The current config looks like this
```
containers.container1 = {
  autoStart  = true;
  hostAddress6 = "fe80::1:1:1:1";
  localAddress6 = "fe80::1:1:1:2";
  config = {config, pkgs, ...}: { }
}
containers.container2 = {
  autoStart  = true;
  hostAddress6 = "fe80::1:1:1:1";
  localAddress6 = "fe80::1:1:1:3";
  config = {config, pkgs, ...}: { }
}
containers.containerN = {
  autoStart  = true;
  hostAddress6 = "fe80::1:1:1:1";
  localAddress6 = "fe80::1:1:1:4";
  config = {config, pkgs, ...}: { }
}
```

What i want is something like this:
```
let
  containerimage = buildContainerImage {config, pkgs, ...}: {}
in
  containers.container1 = {
    autoStart = true;
    hostAddress6 = "fe80::1:1:1:1";
    localAddress6 = "fe80::1:1:1:2";
    # bind container specific stuff into the container via mounts e.g. differing files in /etc or persistent data folders in /var/lib
    image = containerimage;
  }
  containers.container2 = {
    autoStart = true;
    hostAddress6 = "fe80::1:1:1:1";
    localAddress6 = "fe80::1:1:1:3";
    # bind container specific stuff into the container via mounts e.g. differing files in /etc or persistent data folders in /var/lib
    image = containerimage;
  }
  containers.containerN = {
    autoStart = true;
    hostAddress6 = "fe80::1:1:1:1";
    localAddress6 = "fe80::1:1:1:4";
    # bind container specific stuff into the container via mounts e.g. differing files in /etc or persistent data folders in /var/lib
    image = containerimage;
  }
``` 
The idea is that the argument to the function "buildContainerImage" builds a derivation from the system config so it has to be evaluated only once.  

### Additional context
I tried to achieve this in many ways now, thus i can leave a few inb4s:

"Why dont you use nixosGenerators"

I tried using nixos generators. There are two problems with nixos generators:
1. The built image has no idea of the nix store being a shared resource. Everything needed from the nix store is being packaged into the image which makes them bloaty thus negating the whole idea behind a storage-saving nix store.
2. There is no output format that just yields a root filetree. They all export tarballs or .imgs which systemd-nspawn cannot process directly or need a preceding `machinectl import-tar ...`  .
3. I couldn't manage to even get the images to run. There was always problems with either the nix store being read-only or machine-id files missing, this, that. This is definitvely a problem with my incompetence but does not negate the former two points.
4. Maybe one could add a "nixos-container" output format to nixosGenerators to provide exactly the structure that nixos-containers needs.

"Why dont you use dockerTools"

1. The buildImage and buildLayeredImage functions produce single-binary-containers or application containers. I need system containers.
2. I find nixos-containers is a much more elegant system as a whole than docker. My whole point getting into nixos was that i could leave docker out of the equation.

### Notify maintainers

@Lassulus  (i heard from @Profpatsch  that you are quite invested into nixos-containers)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242253
