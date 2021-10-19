From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualized hosts failing to start guest VM after qemu update 6.0.0 -> 6.1.0
Date: Tue, 19 Oct 2021 04:08:22 +0000
Message-ID: <141596.c946350500@nixpkgs.nixlore.dev>
In-Reply-To: <141596@nixpkgs.nixlore.dev>
References: <141596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141596#issuecomment-946350500
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have dug deeper into nested virtualization with QEMU, and found a setting in VirtualBox: `Enable Nested VT-x/AMD-V`, and from my quick tests `runInLinuxVm` is working now with `cpu max`.

For others with a similar problem that can't be fixed from that option, you can create an overlay for `vmTools`

The overlay:
```nix
final: prev:
{
  vmTools = prev.makeOverridable (import ./vmTools_patched.nix) { pkgs = final.pkgs; lib = final.lib; };
}
```
`vmTools_patched.nix` is just a straight copy of https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/vm/default.nix, but with line 17 changed to point to `qemu-common-patched.nix`. `qemu-common-patched.nix` is a straight copy of   `https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/qemu-common.nix` with the changes suggested by @mkg20001 above. It seems a bit heavy handed to overlay the entire `vmTools` set, but I couldn't figure out how to just overlay parts of it.
