From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: add kexec-tarball
Date: Sun, 05 Jun 2022 20:51:01 +0000
Message-ID: <176004.c1146881351@nixpkgs.nixlore.dev>
In-Reply-To: <176004@nixpkgs.nixlore.dev>
References: <176004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176004#issuecomment-1146881351
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kexec-boot.nix relies on the fact that kexec is installed on the host. This function create a tartball ready to be used on any Linux distro without relying on external software (appart from tar).
We use it to bootstrap nixos on physical host  like hetzner booting on minimal rescue Linux distribution. The code is already on
nixos-generate https://github.com/nix-community/nixos-generators/blob/master/formats/kexec.nix which rely on https://github.com/cleverca22/nix-tests/blob/master/kexec/kexec.nix . system.build.image in the later is similar to what kexec-boot provides.
Do you think kexec.nix should be merged with kexec-boot.nix ?
@flokli as you are the original author of kexec-boot you might have an opinion on this ?
