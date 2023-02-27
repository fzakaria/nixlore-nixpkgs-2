From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers: --cidfile flag breaks podman containers running in rootless mode.
Date: Mon, 27 Feb 2023 16:34:18 +0000
Message-ID: <207050.c1446655275@nixpkgs.nixlore.dev>
In-Reply-To: <207050@nixpkgs.nixlore.dev>
References: <207050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207050#issuecomment-1446655275
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 



> We could run it as a proper user service, with lingering, but that falls outside of the domain of nixos and should be done by home manager.

@busti 

I'm not sure about that. I'm basically following the premise that "HM is mainly for managing interactive user accounts", so it could be considered bloat/overkill for e.g. system users on (non-interactive) servers. Because of that, I'm successfully using [this "extension" to the `users` module](https://github.com/EtceteraLabs/nix-config/blob/master/loginctl-linger.nix) to run user services on `nixos` servers. 

In this context, I am revisiting rootless podman containers again, after initially settling for a somewhat hackish rootful method mostly similar to [how it's done here](https://noqqe.de/blog/2021/02/06/nextcloud-mit-nixos-containers/). This is obviously somewhat unsatisfactory since it's both rootful and basically hard-coding "pod functionality" to allow inter-container networking without (having to use) host networking.

I'm not sure how `nixos` modules have evolved since then on this front, but from @DavidCromp 's statement I guess we still don't have a functional convenient module to replace the (rootful) `virtualisation.oci-containers` module. So with this being the case it might be worthwile to settle for non-dynamic, lingering system users running rootless podman containers from `systemd --user` services.
