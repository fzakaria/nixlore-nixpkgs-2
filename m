From: "mode89" <mode89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails if /mnt is not empty
Date: Mon, 24 Jul 2023 03:30:51 +0000
Message-ID: <244643.c1647145565@nixpkgs.nixlore.dev>
In-Reply-To: <244643@nixpkgs.nixlore.dev>
References: <244643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244643#issuecomment-1647145565
X-GitHub-Login: mode89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `/mnt/mnt` isn't allowed to be populated during the installation, perhaps it should be outlined in the documentation, or `nixos-install` should check it before the installation and show an appropriate message in the beginning.

`rmdir`'s message isn't very informative (not even a pointer to a line in source code), so I had to repeat the whole process again several times: format the target's `/` and `/boot`, mount them and wait until `nixos-install` downloaded all of the dependencies, just to make sure that I have a correct final state. Because, otherwise, there is nothing that would indicate that the resulting partial installation is usable.
