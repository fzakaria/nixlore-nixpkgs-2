From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Wed, 15 Mar 2023 17:55:05 +0000
Message-ID: <221318.rc1137536313@nixpkgs.nixlore.dev>
In-Reply-To: <221318.patch.fd429f5bac9a@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.patch.fd429f5bac9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1137536313
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix

I think this is pretty cool, just a few comments

>This allows keeping the generic matrix-synapse build more lean

In this case it seems also borderline useless? Is the motivation here the cli admin tools that come with?
See other comments.

> prevents rebuilds when additional extras or plugins are desired, because
the environment gets composed from the module. It thereby allows most
everyone to rely on the cached package from hydra for faster rebuilds.

This was also already the case though, I don't think many people were building their own synapses.
