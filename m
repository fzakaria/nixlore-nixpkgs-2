From: "mklca" <mklca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken `mkswap-<dev>-start` script
Date: Tue, 16 May 2023 13:32:08 +0000
Message-ID: <232229.c1549683774@nixpkgs.nixlore.dev>
In-Reply-To: <232229@nixpkgs.nixlore.dev>
References: <232229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232229#issuecomment-1549683774
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nicely spotted. As you mentioned in #230153 the swapfile tests pass, despite clearly being affected:

    machine # [   16.348584] systemd[1]: mkswap-var-swapfile.service: Main process exited, code=exited, status=126/n/a
    machine # [   16.439455] systemd[1]: Failed to start Initialisation of swap device /var/swapfile.
    machine # [   16.772791] systemd[1]: Activating swap /var/swapfile...
    machine # [   16.799419] Adding 1020k swap on /var/swapfile.  Priority:-2 extents:1 across:1020k FS
