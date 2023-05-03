From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build EBPF module for opensnitch, at present selecting the ebpf monitor method fails.
Date: Wed, 03 May 2023 14:47:40 +0000
Message-ID: <227294.c1533164355@nixpkgs.nixlore.dev>
In-Reply-To: <227294@nixpkgs.nixlore.dev>
References: <227294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227294#issuecomment-1533164355
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should a new issue be created for actually modifying the opensnitch nixos module to conditionally include the extra module package, as well as link to etc?

I was thinking we could try 

```nix
environment.etc."opensnitchd/opensnitch.o".source = "${config.boot.kernelPackages.opensnitch-ebpf}/etc/opensnitchd/opensnitch.o";
````
Is that valid?
