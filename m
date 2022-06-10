From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minikube: kvm2 plugin fails due to shared library issue
Date: Fri, 10 Jun 2022 08:22:06 +0000
Message-ID: <115878.c1152105593@nixpkgs.nixlore.dev>
In-Reply-To: <115878@nixpkgs.nixlore.dev>
References: <115878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115878#issuecomment-1152105593
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing `pkgs.docker-machine-kvm2` didn't work for me (minikube still fetching its own unpatched binary), so I manually removed  `~/.minikube/bin/docker-machine-driver-kvm2` and symlinked it to `/run/current-system/sw/bin/docker-machine-driver-kvm2`

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `""`
 - nixpkgs: `/nix/store/z1lxp4xlzkigxjj9vpjnfva2vim8x1zm-source`
```

If using `home-manager`, you could do:

```nix
home.file = {
      # Patch Minikube kvm2 driver, see https://github.com/NixOS/nixpkgs/issues/115878
      ".minikube/bin/docker-machine-driver-kvm2".source = "${pkgs.docker-machine-kvm2}/bin/docker-machine-driver-kvm2";
};
```
