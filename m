From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graphical-session.target doesn't always start when running wayland sessions
Date: Wed, 27 Jul 2022 16:03:22 +0000
Message-ID: <169143.c1196952929@nixpkgs.nixlore.dev>
In-Reply-To: <169143@nixpkgs.nixlore.dev>
References: <169143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169143#issuecomment-1196952929
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah looks like the xsession script is simply appened to all the files in the xsession directory ending in `-xsession`, so perhaps, as a minimal fix we just need to modify the following lines to do the same for files in the `wayland-sessions` directory?
https://github.com/danme/nixpkgs/blob/bd9c5b933cfe4b3bc71b962fe6436f5d373c3b29/nixos/modules/services/x11/display-managers/default.nix#L418-L419

I think modify the script to eventually make it more general as you recommended would be a better long term solution though.
