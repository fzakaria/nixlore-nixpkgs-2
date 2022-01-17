From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/virtualisation/linode-image: init
Date: Mon, 17 Jan 2022 22:45:10 +0000
Message-ID: <155426.c1014934113@nixpkgs.nixlore.dev>
In-Reply-To: <155426@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426#issuecomment-1014934113
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of notes:
- I decided against adding Longview to the default configuration due to its explicit dependency on a private API key
- The disk configuration (/dev/sda as boot and /dev/sdb as swap) is based on the default configuration for images created by Linode through their Wizard and standard "simple" API interfaces
- Linode images _must_ be uploaded gzipped, and with no partition table (thus requiring `boot.loader.grub.forceInstall` to be set)
- Most of this configuration is given in the [Linode NixOS configuration guide](https://www.linode.com/docs/guides/install-nixos-on-linode/), but some parts are not -- particularly kernel modules and the partitionless disk scheme. Those which were not given by the guide were found experimentally by following the guide and observing the generated `hardware-configuration.nix` file.
- The Linode wizard and standard API will overwrite the shadow file on disk creation to set the root passsword, which can have unexpected/unintended side-effects.
- I do not know what specifying an authorized ssh key in the wizard or via the API will do.
- Due to the simplicity of the configuration, I'm also opening to backporting this to 21.11
