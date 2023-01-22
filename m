From: "naggie" <naggie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Sun, 22 Jan 2023 21:50:28 +0000
Message-ID: <188719.c1399617896@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1399617896
X-GitHub-Login: naggie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems those rules allow anyone in the `dialout` group to access the device, but I think it won't matter for my use case (frigate with docker). Useful to know though, thanks.

I had some success after figuring out out to use the derivation as a package, directly in the system `configuration.nix` -- I added `(pkgs.callPackage ./edgetpu/default.nix { })` to `environment.systemPackages`.

This triggers a build of the edgetpu driver, but it fails after some time compiling. I think this might be something to do with newer, incompatible or broken nix packages from the 22.11 channel.
![image](https://user-images.githubusercontent.com/208440/213942197-83c56dd3-2a78-4ac5-9231-c63b7f2ed72f.png)

I guess it's probably flatbuffers itself being broken on nix. I'll keep looking unless you've seen this too?
