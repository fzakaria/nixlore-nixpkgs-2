From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH not set after upgrade to 21.11 / 2.4 (single-user installation on ArchLinux)
Date: Tue, 21 May 2024 15:34:36 +0000
Message-ID: <149791.c2122904091@nixpkgs.nixlore.dev>
In-Reply-To: <149791@nixpkgs.nixlore.dev>
References: <149791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149791#issuecomment-2122904091
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happening under 23.11 on Debian,

Another workaround, I saw discussed in ArchLinux bug trackers is that `NIX_PATH` being defined in the `/usr/lib/environment.d/nix-daemon.conf`, commenting out the variable definition, and restarting the `nix-daemon` systemd service fixed the issue, because it unsets the `NIX_PATH`, for the service.

@Gerschtli's workaround also works.

Does anyone has any recommandation on how we could fix this issue for good, just not by relying on workarounds, should a PR be made in Nix source code to handle the situation in a better way ?
