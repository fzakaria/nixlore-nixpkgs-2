From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS Client VPN for Linux
Date: Sat, 26 Jun 2021 18:41:34 +0000
Message-ID: <128022.c869045195@nixpkgs.nixlore.dev>
In-Reply-To: <128022@nixpkgs.nixlore.dev>
References: <128022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128022#issuecomment-869045195
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case it's helpful to anyone, here's the minimal set of patches I found necessary to get as far as the `There was a problem` dialog.

```
patchelf \
	--set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
	--set-rpath "/nix/store/ikl21vjfq900ccbqg1xasp83kadw6q8y-glibc-2.32-46/lib:/nix/store/5lgyy30nyvq59c4m2a7skmwaqz3jja3n-gcc-10.3.0-lib/lib:/nix/store/p3siqrak0k6nqa84gqkclb8cva7790l2-gtk+3-3.24.27/lib" \
	out/opt/awsvpnclient/AWS\ VPN\ Client

patchelf \
	--set-rpath "/nix/store/bydin6pjfb07wqww7a28ib9vzwwhqlg4-icu4c-69.1/lib" \
	out/opt/awsvpnclient/System.Globalization.Native.so

patchelf \
	--set-rpath "/nix/store/bydin6pjfb07wqww7a28ib9vzwwhqlg4-icu4c-69.1/lib" \
	out/opt/awsvpnclient/Service/System.Globalization.Native.so
```
