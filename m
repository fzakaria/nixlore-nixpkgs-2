From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPD fails to start
Date: Mon, 16 Jan 2023 18:53:50 +0000
Message-ID: <211103.c1384439560@nixpkgs.nixlore.dev>
In-Reply-To: <211103@nixpkgs.nixlore.dev>
References: <211103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211103#issuecomment-1384439560
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mpd.service: Failed to set up special execution directory in /var/lib: Not a directory

This line is coming directly from systemd, not the start script: it's failing to set the state directory (/var/lib/mpd) up. So, the problem could has something to do with the file system or systemd.
I would check that /var/lib is mounted (if it's a mount point), the permissions are ok, the file system is not corrupted...
