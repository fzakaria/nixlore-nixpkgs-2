From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.13 -> 0.3.15
Date: Tue, 03 Nov 2020 07:06:14 +0000
Message-ID: <102514.c720943712@nixpkgs.nixlore.dev>
In-Reply-To: <102514@nixpkgs.nixlore.dev>
References: <102514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102514#issuecomment-720943712
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I had binaries filtered out in Meld, it is installed to `$lib/lib/pipewire-0.3` so we will need to add `load-module` directive to the config file.

Of course, this means we will need to make pipewire load a config from `/etc` so we will need a patch like https://github.com/NixOS/nixpkgs/blob/36a0c931ffcdebca713f3bfd41215afd972ed891/pkgs/os-specific/linux/firmware/fwupd/add-option-for-installation-sysconfdir.patch to distinguish between installation and runtime paths. And then generate the config file in a module and link all those unedited files using `environment.etc` option.
