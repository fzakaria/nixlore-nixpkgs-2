From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minikube: kvm2 plugin fails due to shared library issue
Date: Mon, 26 Apr 2021 21:28:59 +0000
Message-ID: <115878.c827158389@nixpkgs.nixlore.dev>
In-Reply-To: <115878@nixpkgs.nixlore.dev>
References: <115878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115878#issuecomment-827158389
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is likely the fact that minikube downloads a pre-built binary (`docker-machine-driver-kvm2`), and [unpatched binaries usually don't run on NixOS out-of-the-box](https://nixos.wiki/wiki/Packaging/Binaries).

```console
$ file docker-machine-driver-kvm2
docker-machine-driver-kvm2: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, for GNU/Linux 2.6.32, Go BuildID=2Ky3_TJwhkFqdZ3ZeXlJ/mc6R2KhI-SnHU-Ibwb6f/FCnHVcUO9u5hsmE0hjlr/2cDp9WtsFrI4hwsChrCn, BuildID[sha1]=ed7fffed63cf1d6804a8c11c373c65f18178ed45, not stripped
```

The binary has the interpreter set to `/lib64/ld-linux-x86-64.so.2`, which does not exist under NixOS.

I imagine a true solution would be something similar to what is done for e.g. Terraform, where providers are built with Nix, rather than blobs downloaded by the tool at runtime.

You could try using `patchelf`, as suggested in the wiki article, on `~/.minikube/bin/docker-machine-driver-kvm2`.
