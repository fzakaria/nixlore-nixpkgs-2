From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add extraPackages to streamNixShellImage
Date: Mon, 20 Nov 2023 00:13:25 +0000
Message-ID: <260064.c1818028355@nixpkgs.nixlore.dev>
In-Reply-To: <260064@nixpkgs.nixlore.dev>
References: <260064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260064#issuecomment-1818028355
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would take us in a direction where slowly all of OCI creeps into this function, in a messy and inconsistent way.
OTOH if you'd factor out a shell launcher script or something like that from this, you would decouple the "nix-shell" logic from the container logic, and you'd be much more free to launch things the way you want, create a custom entrypoint, etc.
