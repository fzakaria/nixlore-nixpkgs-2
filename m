From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plantuml-server 1.2021.12 -> 1.2022.2
Date: Thu, 10 Mar 2022 23:26:17 +0000
Message-ID: <163431.c1064618017@nixpkgs.nixlore.dev>
In-Reply-To: <163431@nixpkgs.nixlore.dev>
References: <163431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163431#issuecomment-1064618017
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a little bit of testing. When I started the service from this branch SVG generation didn't work. I was able to fix the problem by replacing `jdk17_headless` with `jdk` in `nixos/modules/services/web-apps/plantuml-server.nix`. 


The error is `NoClassDefFoundError: Could not initialize class net.sourceforge.plantuml.ugraphic.UFont`

My test setup:

* Create `configuration.nix`

```
{ pkgs, ... }:

{
  services.plantuml-server = {
    enable = true;
    listenHost = "0.0.0.0";
    listenPort = 28080;
  };
  users.users.root.password = "hunter2";
  users.mutableUsers = false;
  services.qemuGuest.enable = true;
  environment.systemPackages = with pkgs; [ lynx ];
}

```

* Run:

```
nixos-rebuild build-vm --fast -I nixos-config=./configuration.nix -I nixpkgs=.
result/bin/run-nixos-vm
```

* Inside the VM, after login (root:hunter2) run:

```
lynx localhost:28080/plantuml/
```
