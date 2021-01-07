From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd units don't have an [Install] section
Date: Thu, 07 Jan 2021 16:17:00 +0000
Message-ID: <108643.c756217045@nixpkgs.nixlore.dev>
In-Reply-To: <108643@nixpkgs.nixlore.dev>
References: <108643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108643#issuecomment-756217045
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the relevant code from home-manager.

https://github.com/nix-community/home-manager/blob/a361541c10ec0b167488192631cb86ca07a145d2/modules/systemd.nix#L18-L55

That's quite elegant! Much more compact than in NixOS, but of course it's easy to learn from past mistakes.  However, home-manager is acting directly on the user's home directory, so an install section is also not needed here because symlinks can be set up easily.

In contrast to NixOS this is on a per-user basis, so there is no difficulty with the current all-or-nothing situation for user units in NixOS.  Right now you can only enable a user unit for all users (including root, yuck!) or nobody.  Hence options like `services.emacs.install = true` are inherently broken.
