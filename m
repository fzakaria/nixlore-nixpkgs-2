From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-media-service Systemd service not working properly
Date: Thu, 11 Nov 2021 23:09:54 +0000
Message-ID: <145556.c966689311@nixpkgs.nixlore.dev>
In-Reply-To: <145556@nixpkgs.nixlore.dev>
References: <145556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145556#issuecomment-966689311
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Delete the symlink from `~/.config/systemd/user` so it gets recreated correctly. Seems flakes (and I think I've heard about home-manager doing this too) have a tendency of not always updating service symlinks in $HOME correctly.

EDIT: as you can see the symlink there refers to a much, much older pipewire version than what your flake should contain.
