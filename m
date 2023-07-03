From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers: --cidfile flag breaks podman containers running in rootless mode.
Date: Mon, 03 Jul 2023 21:41:41 +0000
Message-ID: <207050.c1619180181@nixpkgs.nixlore.dev>
In-Reply-To: <207050@nixpkgs.nixlore.dev>
References: <207050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207050#issuecomment-1619180181
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have personally switched to doing that from within a home-manager config which I now have as a part of my server config.

Better late than never :wink: 

That is actually not such a bad idea I guess, since if HM is used as a `nixos` module it could be considered little more (in terms of bloat) than an extra wrapper on top of `users`, though it's still a parallel universe to "pure" `nixos`

As far as using a service that just wraps `podman-compose` that's actually also what I ended up doing for e.g. a VPS install of `jitsi-meet`, since a painless production install through the `nixos` module is still quite far away (it's currently too rudimentary for that). Maybe even a very thin generic nix wrapper around the `compose.yaml` (optionally) and the (user or rootful) service could go a long way for good UX? (meaning minimal boiler plate). For good measure one could throw in some `envsubst` or convenient handling of `env` files possibly from `/run/secrets` (`sops-nix`) etc. to make life easier.
