From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS modules: Add mkSuperOptionAlias and mkForEachSubModule.
Date: Mon, 17 Jan 2022 14:39:18 +0000
Message-ID: <152785.c1014613841@nixpkgs.nixlore.dev>
In-Reply-To: <152785@nixpkgs.nixlore.dev>
References: <152785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152785#issuecomment-1014613841
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it shouldn't be possible for submodules to modify the super-configuration at all. I.e. it should not be possible for `security.acme.certs` to modify `services.systemd.services`.

The big problem with the NixOS module system as currently used is that it breaks POLA, i.e. any top-level module can modify anything. For instance, the `postgresql` module can change my window manager settings. So we should move to submodules that have a much more limited scope (e.g. a "system service" submodule type that can declare a systemd unit but can't mess with the global system configuration). But obviously that depends on submodules not being able to modify the parent configuration.
