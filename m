From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcc: devendor libbpf
Date: Sun, 04 Apr 2021 07:57:43 +0000
Message-ID: <118121.c812991529@nixpkgs.nixlore.dev>
In-Reply-To: <118121@nixpkgs.nixlore.dev>
References: <118121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118121#issuecomment-812991529
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The points of @martinetd sounds reasonable. We cannot use `/run/booted-system/kernel-modules/` however in the current form however since it does not contain kernel headers right now but only kernel modules. There are two solutions to this problem so
that we can apply in our nixos bcc module:

1. Load the `kheaders` by default
2. Install kernel headers into system closure so they are also available at `/run/booted-system/kernel-modules/`
