From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam games fail to start with "Couldn't find matching GLX visual"
Date: Sun, 13 Dec 2020 14:52:55 +0000
Message-ID: <106503.c744018713@nixpkgs.nixlore.dev>
In-Reply-To: <106503@nixpkgs.nixlore.dev>
References: <106503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106503#issuecomment-744018713
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found another possible lead:

In `steam.sh`, when `STEAM_RUNTIME` is set, the LD_LIBRARY_PATH is *replaced* by the Runtime's generated paths. In previous versions of `steam.sh`, the Runtime's paths were instead prepended.

Unfortunately, trying to modify `steam.sh` results in it being replaced on next run.

As Nix ships it's own Steam Runtime, it could be modified to add the paths to the graphics drivers.
