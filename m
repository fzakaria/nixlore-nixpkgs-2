From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ipfs: Only set ReadWritePaths when hardened
Date: Wed, 30 Mar 2022 16:56:19 +0000
Message-ID: <166340.c1083386885@nixpkgs.nixlore.dev>
In-Reply-To: <166340@nixpkgs.nixlore.dev>
References: <166340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166340#issuecomment-1083386885
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that applying ``systemd.services.ipfs.serviceConfig.ReadWritePaths = lib.mkForce [ ];`` to my configuration fix my broken ``/ipfs`` mount. (broken as in it does (correctly) refuse to list subdir of ``/ipfs``, but also of every other path that should have worked).
