From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia-bin is broken
Date: Tue, 19 Jul 2022 07:34:45 +0000
Message-ID: <181960.c1188703966@nixpkgs.nixlore.dev>
In-Reply-To: <181960@nixpkgs.nixlore.dev>
References: <181960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181960#issuecomment-1188703966
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @mortenpi for making the connection and thank you @ninjin for the general summary of the problem.

It would be really great if julia could patch the libraries from BinaryBuilder upon installation.
As this is not yet the case, I still miss how to fix the dependencies on my system.

## FHS
I looked through the methods of [this stackoverflow answer](https://unix.stackexchange.com/questions/522822/different-methods-to-run-a-non-nixos-executable-on-nixos/522823#522823) and it seems only the FHS works in general (which could be fine, still need to check). Interestingly, I came to this bug only after upgrading to nixos 22.05, and haven't encountered it before, because of another bug I needed to switch now from vscode-fhs to vscode. So apparently I just was in a FHS before and hence everything worked.

## Patchelf
While you @ninjin recommend to use patchelf in the other issue, I don't understand how this could be done. I am installing packages via Julia package manager, and definitely want to stick to this. Hence the only derivation which could be fixed is the `julia-bin` derivation itself.

How to fix `julia-bin` to use patchelf in order to fix the artifact binaries?
