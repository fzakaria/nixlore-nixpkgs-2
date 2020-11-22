From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runc: add wrapper for systemd
Date: Sun, 22 Nov 2020 09:52:43 +0000
Message-ID: <104545.r536045341@nixpkgs.nixlore.dev>
In-Reply-To: <104545@nixpkgs.nixlore.dev>
References: <104545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104545#pullrequestreview-536045341
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The only occurence to `systemctl` seems to be in `libcontainer/cgroups/systemd/user.go`, which should better be taken from `/run/current-system/systemd/bin` instead of `${pkgs.systemd}/bin`, for the same reasons as https://github.com/NixOS/nixpkgs/pull/88492.
