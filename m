From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove KVM assumption
Date: Sat, 06 May 2023 18:01:17 +0000
Message-ID: <229361.c1537192852@nixpkgs.nixlore.dev>
In-Reply-To: <229361@nixpkgs.nixlore.dev>
References: <229361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229361#issuecomment-1537192852
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> qemu_kvm is quite a poor name; qemu_small_host might be better and wouldn't cause a collision with established terminology, thus preventing my assumption

absolutely agree it is a bad name

> A better approach would be to set the deadline based on machine speed

When talking about timeouts, I was not talking about Hydra or overall derivation build time, but things like systemd services and service-internal timeouts in NixOS test VMs.
We can afaik not reliably change these timeouts (except maybe if we can simulate that the system clock runs slower inside the VM?)

> nixpkgs drops its insistance of KVM

Okay, so you want to remove the `requiredSystemFeatures = [ "kvm" ];`?
Consider this: When you have several remote builders, some of which have kvm support and others don't, it would be much smarter to run these derivations on the ones that _do_ have kvm support. Removing the feature flag from the derivation would make it impossible to perform this kind of scheduling.

Instead, it might be better to rename the system feature to "vm" or "qemu", to signify that you can also enable this feature in nix.conf on hosts that don't have kvm, to tell Nix to run VM derivations on that host.
