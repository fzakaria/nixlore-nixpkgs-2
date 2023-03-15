From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Wed, 15 Mar 2023 18:01:08 +0000
Message-ID: <221318.rc1137544796@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137536313@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137536313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1137544796
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix

By lean I mean that we don't include every possible dependency in the core package. <del>This reduces the closure from 577 MB down to 381 MB.</del>

By allowing to make certain features optional we have two ways. Either we append
them to `propagatedBuildInputs`, which will force a rebuild when diverting from the
default package. Or we modify the `PYTHONPATH` and don't incur that cost.
