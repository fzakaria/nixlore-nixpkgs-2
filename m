From: "I-Want-ToBelieve" <I-Want-ToBelieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: distrobox read-only filesystem error
Date: Mon, 23 Oct 2023 16:52:37 +0000
Message-ID: <253756.c1775613130@nixpkgs.nixlore.dev>
In-Reply-To: <253756@nixpkgs.nixlore.dev>
References: <253756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253756#issuecomment-1775613130
X-GitHub-Login: I-Want-ToBelieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<del>I've been trying to get systemd in the container to work without success, if you don't need systemd, </del>using the command below should successfully create an archlinux

use podman, docker don't work!
```
~ via  v18.18.0 via 🐍 v3.9.18 
❯ cat ~/.config/distrobox/distrobox.conf
container_manager="podman"
container_additional_volumes="/etc/static/profiles/per-user:/etc/profiles/per-user:ro"
```
```distrobox create --image quay.io/toolbx-images/archlinux-toolbox:latest --name archlinux --volume /etc/static/profiles/per-user:/etc/profiles/per-user:ro --verbose```
with systemd
```
distrobox create --image archlinux:latest --name archlinux --additional-packages "systemd" --volume /etc/static/profiles/per-user:/etc/profiles/per-user:ro --init --verbose
```
```
distrobox enter archlinux

sudo systemctl status
```
ref: https://bbs.archlinux.org/viewtopic.php?id=234813
