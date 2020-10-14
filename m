From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloud-init: 0.7.9 -> 20.2 (python3!)
Date: Wed, 14 Oct 2020 23:18:32 +0000
Message-ID: <95746.c708710399@nixpkgs.nixlore.dev>
In-Reply-To: <95746@nixpkgs.nixlore.dev>
References: <95746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95746#issuecomment-708710399
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed my commits on top.

I opted against changing the cloud-init patch to use `hostnamectl`, because:
 - This would require dropping  https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/systemd/default.nix#L45. Currently `hostnamectl set-hostname`… throws a NixOS-specific error message.
 - Even when I drop this patch, it only seemed to affect the kernel hostname retrieved via `uname -n`, not the output of the `hostname` command. I'm not sure if this is intended behaviour, but just changing the hostname like it was in the patch did work, so fine for me.

I also added a test checking the hostname change being successful, and bumped to 20.3 (which required some more tests to be disabled), PTAL.
