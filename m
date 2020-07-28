From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: module request: virtualisation -- ESXi image, guest support
Date: Tue, 28 Jul 2020 20:54:00 +0000
Message-ID: <94104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94104
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## ESXi Virtualisation Support
There are currently plenty of virtualisation modules for both images and guests.
ESXi is not among those provided.

While VMWare images _ought_ to work, from what I've found, ESXi is known to be [notoriously picky](https://www.virtualbox.org/ticket/7982#comment:17) when it comes to OVA/OVF imports.
___
I posted a bit more on the issue on [Discourse](https://discourse.nixos.org/t/virtualization-ova-ovf-esxi-support-extended-ova-customization/7536).

My current workflow is a complicated mess that involves importing `nixos-generators`, generating a VirtualBox image, extracting the generated OVA, modifying the OVF definition, re-calculating the hashes in the `mf` file, and re-packaging the OVA.

While the edits that I am doing to the OVA could potentially be improved by applications like [cot](https://github.com/glennmatthews/cot) (see also: https://github.com/glennmatthews/cot/issues/80), it would be nice to eventually see some of these changes make it upstream.
___
My current approach is so hacky that I'm not sure it would be a welcome addition in its current state.

I'm open to ideas, but I'm hoping to eventually be able to run e.g. `nixos-generate -f esxi` without all hacks I currently have to maintain.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94104
