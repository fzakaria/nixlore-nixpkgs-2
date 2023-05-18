From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo nixos-rebuild edit` doesn't use default editor
Date: Thu, 18 May 2023 00:19:48 +0000
Message-ID: <232558.c1552383894@nixpkgs.nixlore.dev>
In-Reply-To: <232558@nixpkgs.nixlore.dev>
References: <232558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232558#issuecomment-1552383894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fricklerhandwerk can you please move this?

This is working as expected, see https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L418
The `EDITOR` variable is not set, you probably want to run `sudo -E` or chmod/chown your config so that it can be edited by your normal user.
