From: "davidkna" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers: --cidfile flag breaks podman containers running in rootless mode.
Date: Tue, 20 Dec 2022 22:20:35 +0000
Message-ID: <207050.c1360393296@nixpkgs.nixlore.dev>
In-Reply-To: <207050@nixpkgs.nixlore.dev>
References: <207050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207050#issuecomment-1360393296
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `--cidfile=%t/%n.ctr-id` might work, assuming systemd expands it to something sensible for rootless containers. This would require moving to `ExecStart` because it's a systemd variable.  `podman generate systemd --new` uses it for both in case of root and rootless containers.
