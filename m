From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/jupyterhub: init service
Date: Thu, 06 Aug 2020 15:59:56 +0000
Message-ID: <94783.c670018572@nixpkgs.nixlore.dev>
In-Reply-To: <94783@nixpkgs.nixlore.dev>
References: <94783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94783#issuecomment-670018572
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current implementation is enough to test that things work. Still need to add the kernel support done in the jupyter module.
Here is a basic nixops test that I've been doing before writing a nixos test.

`deployment.nix`
```nix
let pkgs = import <nixpkgs> { };
in {
  machine = {
    deployment.targetEnv = "libvirtd";
    deployment.libvirtd.imageDir = "/var/lib/libvirt/images";

    services.jupyterhub = {
      enable = true;
      port = 80;
      kernels = import ./kernels.nix { inherit pkgs; };
    };

    networking.firewall.allowedTCPPorts = [ 80 ];

    security.pam.services.login.setLoginUid = false;

    users.users.costrouc = {
      isNormalUser = true;
      home = "/home/costrouc";
      description = "Chris Ostrouchov";
      extraGroups = [ "wheel"];
      hashedPassword = "$6$og2KAu0wj$ce4zFxN5bd0fz1q/jTDO6o.wcxtm6lhXOZ.Dno34W5Rih1IJVjyiRJiIIqVxNF309XK0cP.F0eNu7ttW5qF8N.";
    };
  };
}
```
`kernels.nix`
```nix
{ pkgs }:

{
  python27Kernel = (
      let env = (pkgs.python2.withPackages(p: with p; [
            ipykernel numpy scipy
          ])).override (args: { ignoreCollisions = true; });
      in {
        displayName = "Python 2.7";
        argv = ["${env.interpreter}" "-m" "ipykernel_launcher" "-f" "{connection_file}"];
        language = "python";
        logo32 = "${env}/${env.sitePackages}/ipykernel/resources/logo-32x32.png";
        logo64 = "${env}/${env.sitePackages}/ipykernel/resources/logo-64x64.png";
      });

  python37Kernel = (
    let env = pkgs.python37.withPackages(p: with p; [
          ipykernel numpy scipy
        ]);
    in {
      displayName = "Python 3.7";
      argv = ["${env.interpreter}" "-m" "ipykernel_launcher" "-f" "{connection_file}"];
      language = "python";
      logo32 = "${env}/${env.sitePackages}/ipykernel/resources/logo-32x32.png";
      logo64 = "${env}/${env.sitePackages}/ipykernel/resources/logo-64x64.png";
    });

  python38Kernel = (
    let env = pkgs.python38.withPackages(p: with p; [
          ipykernel numpy scipy numba nixpkgs
        ]);
    in {
      displayName = "Python 3.8";
      argv = ["${env.interpreter}" "-m" "ipykernel_launcher" "-f" "{connection_file}"];
      language = "python";
      logo32 = "${env}/${env.sitePackages}/ipykernel/resources/logo-32x32.png";
      logo64 = "${env}/${env.sitePackages}/ipykernel/resources/logo-64x64.png";
    });

  cKernel = (
    let env = pkgs.python3.withPackages(p: with p; [
          jupyter-c-kernel
        ]);
    in {
      displayName = "C";
      argv = ["${env.interpreter}" "-m" "jupyter_c_kernel" "-f" "{connection_file}"];
      language = "c";
    });

  rustKernel = {
    displayName = "Rust";
    argv = ["${pkgs.evcxr}/bin/evcxr_jupyter" "--control_file" "{connection_file}"];
    language = "Rust";
  };

  rKernel = (
    let env = pkgs.rWrapper.override { packages = with pkgs.rPackages; [
        IRkernel ggplot2
    ];};
    in {
       displayName = "R";
       argv = ["${env}/bin/R" "--slave" "-e" "IRkernel::main()" "--args" "{connection_file}"];
       language = "R";
    });

  ansibleKernel = (
    let env = (pkgs.python3.withPackages(p: with p; [
          ansible-kernel ansible
        ])).override (args: { ignoreCollisions = true; });
    in {
      displayName = "Ansible";
      argv = ["${env.interpreter}" "-m" "ansible_kernel" "-f" "{connection_file}"];
      language = "ansible";
    });

  bashKernel = (
    let env = pkgs.python3.withPackages(p: with p; [
          bash_kernel
        ]);
    in {
      displayName = "Bash";
      argv = ["${env.interpreter}" "-m" "bash_kernel" "-f" "{connection_file}"];
      language = "Bash";
    });
}
```
The password is `asdf` and the service will be running on port `80`
