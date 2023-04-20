From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build EBPF module for opensnitch, at present selecting the ebpf monitor method fails.
Date: Thu, 20 Apr 2023 20:50:51 +0000
Message-ID: <227294.c1516929023@nixpkgs.nixlore.dev>
In-Reply-To: <227294@nixpkgs.nixlore.dev>
References: <227294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227294#issuecomment-1516929023
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh nice that you've managed to package the kernel module. Would you like to open a pull request for it?

@onny It isn't 100 percent ready to go, there are a few issues. 

1. Should this even be a separate package? It seems to me that it could either be its own package, which could be conditionally included in the opensnitch nixos module if the ebpf method is chosen. The other way could be to integrate this code into the opensnitch package itself.
2.  The package would ideally be compiled utilizing the specific kernel sources of the users nixos configuration. Is it possible to add some code to the opensnitch nixos module which could automatically use whatever kernel src the user has configured? 
3. The resulting opensnitch.o file has to be installed into /etc/opensnitchd, which would need to be done in the nixos module using environment.etc

Let me know what you all think about these thoughts. I am fairly new to packaging with nix, and feel a little over my head with how to implement this, so at this time I don't have a PR with a concrete suggestion of what to do.
