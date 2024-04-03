From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mojo
Date: Wed, 03 Apr 2024 14:08:20 +0000
Message-ID: <257274.c2034724674@nixpkgs.nixlore.dev>
In-Reply-To: <257274@nixpkgs.nixlore.dev>
References: <257274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257274#issuecomment-2034724674
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will attempt to package it when I can find the time. In the meantime, you can use modular cli to download mojo in Distrobox. 
```
distrobox create --name ubuntu --init --image ubuntu:latest
```
Then, for the modular cli installation (as per the instructions) you need to enter the image **not using Distrobox, but Podman** (docker might work, but I did not try it). 
```
podman container exec -it ubuntu bash
```
Inside the Ubuntu image, install modular cli and mojo [as you would normally](https://docs.modular.com/mojo/manual/get-started/).
After you install Mojo, you can use it in the distrobox, no need to enter the image with Podman.
```
distrobox enter ubuntu
mojo
```
 Just make sure you correctly appended `PATH`.
