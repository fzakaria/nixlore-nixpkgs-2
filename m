From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: enable homed
Date: Sat, 26 Sep 2020 21:31:40 +0000
Message-ID: <98299.c699550426@nixpkgs.nixlore.dev>
In-Reply-To: <98299@nixpkgs.nixlore.dev>
References: <98299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98299#issuecomment-699550426
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, as far as I have seen it we just should be able to add the tools to the path of systemd-homed.service. my question is, should everything be included, or should there be a nixos option to enable and disable those filesystems?

A good starting point might be `config.system.fsPackages`, even though it's heavily influenced by `boot.supportedFilesystems`, which might not be enough.

We can't really know what filesystem a homed user wants to create/mount before they try.
