From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Fri, 21 Jul 2023 07:23:48 +0000
Message-ID: <244477.c1645108259@nixpkgs.nixlore.dev>
In-Reply-To: <244477@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#issuecomment-1645108259
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what this solves for?

See my previous [comment](https://github.com/NixOS/nixpkgs/pull/244477#issuecomment-1645085471):

 > To pass environment variables suffixed by _FILE without special permission on the corresponding file (by leveraging systemd credentials, the file can be owned by root).
> Better security overall as a systemd unit for a given cert cannot access secrets for systemd units for other certs.

> The `environmentFile` is just that, and can be generated in your nix configs through pkgs.writeText if you plan to put environment variables in your configuration (not recommended), or can point to a file somewhere else on the file system for other use cases. Adding an option which explicitly enables a bad practice (AKA credentials in your nix store/configs if not using this _FILE prefix) seems like a bad idea to add, 

Your comment made me understand that it can be worse to use `credentials` with variables not suffixed by `_FILE` (world-readable via systemd unit) compared to using `credentialsFile` with restricted permissions. You have a good point.

Perhaps both options have their value then. And `credentials` could get better explanations and/or restriction on only variables suffixed by `_FILE`. What do you think?

> and for other use cases It's not clear what we gain over environmentFile.

See the reasons explained above. But the origin of my PR was motivated purely for variables suffixed by `_FILE`.
