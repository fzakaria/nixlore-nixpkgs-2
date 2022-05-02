From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation.oci-containers: Use podman as the default backend
Date: Mon, 02 May 2022 14:10:50 +0000
Message-ID: <170650.c1114927885@nixpkgs.nixlore.dev>
In-Reply-To: <170650@nixpkgs.nixlore.dev>
References: <170650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170650#issuecomment-1114927885
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People shouldn't touch `stateVersion`, only if they're willing to manually do (pretty undocumented migrations).

> `virtualisation.oci-containers.backend` is now set to `podman` by default. If you still want to use Docker on systems where `system.stateVersion` is set to to `"22.05"` set `virtualisation.oci-containers.backend = "docker";`.

@adisbladis Maybe add a

> For new installations, …

in front, and a

> Old systems with older `stateVersions` stay with "docker".

Afterwards, to make it more clear?
