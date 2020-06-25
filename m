From: "i077" <i077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/restic: Add rclone options
Date: Thu, 25 Jun 2020 12:42:46 +0000
Message-ID: <91424.c649516749@nixpkgs.nixlore.dev>
In-Reply-To: <91424@nixpkgs.nixlore.dev>
References: <91424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91424#issuecomment-649516749
X-GitHub-Login: i077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rclone is already in the PATH of the systemd service (see line 242 of the restic module), if that's what you're asking. Users don't need to install rclone separately to start a backup service.

I'm not sure how to add it outside other than exporting a new PATH or just adding it to `environment.systemPackages` (which is what I did in the test). You'll need rclone outside of restic to set up the remote separately anyways.
