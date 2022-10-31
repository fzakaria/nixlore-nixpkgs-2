From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Mon, 31 Oct 2022 16:16:23 +0000
Message-ID: <198113.c1297335799@nixpkgs.nixlore.dev>
In-Reply-To: <198113@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#issuecomment-1297335799
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because security is ridiculously hard even for specialists: you can't expect users to make good decisions.

Sorry, but to me this seems like a strawman: yes, security is hard, but we're talking about a small subset: managing secrets.

Most of the flakes-related stuff seems to be about `services.grafana.settings.admin_password="foobar";`. This is a bad idea anyways since it'll end up in the world-readable Nix store. To quote myself: "If you don't care about secret management". If you want to spin up an instance for testing/development/in a super-internal network then this is probably fine and noone will care.

> The closest thing we have is a passwordFile pattern, and it's a good solution, except that it is not enforced and there's no native way to take advantage of that

What do you mean with taking advantage of it? Nix-based deployment tools actually provide support for secrets. And well, e.g. networkd's wireguard integration doesn't even support verbatim PrivateKeys in the NixOS config and I removed raw passwords from Nextcloud quite recently. I think we actually refuse new modules with passwords ending up in the Nix store.

@SuperSandro2000 would you agree with removing the assertions? Then it'd be fine by me.
