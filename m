From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Mon, 31 Oct 2022 23:17:43 +0000
Message-ID: <198113.c1297804379@nixpkgs.nixlore.dev>
In-Reply-To: <198113@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#issuecomment-1297804379
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, but to me this seems like a strawman: yes, security is hard, but we're talking about a small subset: managing secrets.

This is a pretty big subset, I would say. There is a lot of fundamentally different ways to manage secrets, and even more specific ones, for which we don't have a suggested, officially supported way.

> Most of the flakes-related stuff seems to be about `services.grafana.settings.admin_password="foobar";`. This is a bad idea anyways since it'll end up in the world-readable Nix store.

Yes, it is a bad idea. But once again, we don't really have a model in mind that provides security both at scale and conveniently, do we?

> Nix-based deployment tools actually provide support for secrets.

Except that there's no "blessed" deployment tool, so to speak. I have assumed NixOps to be one, so I tried searching the docs for it on nixos.org: NixOS manual links to the NixOps Github repo, which links to the hydra build of the NixOps manual. So the manual isn't even on the main site.
If we don't have a blessed deployment tool, then it's third-party programs with custom solutions built on top for which we don't provide official support. That itself will discourage a lot of people from trying deployment tools. And for other people we can't really provide proper support, because well, the projects are unofficial and we don't have a blessed method. And anyway, we should probably provide a NixOS-without-deploy-tool way of managing secrets if we don't make deploy tools the primary method of interacting with NixOS systems.
Basically, and I guess I sound like a broken record at this point, my problem is that we're trying to provide a DIY distro where you can do whatever you want while at the same time limiting what you can build. It is not the problem of whether the limitation makes sense or not, it is a problem of us introducing limitations as if we ship a ready product, while we do not in fact ship a ready product - we ship building blocks. Ideally, we'd ship a ready product with a lot of options to choose from, and that requires solving the problems I described.

> And well, e.g. networkd's wireguard integration doesn't even support verbatim PrivateKeys in the NixOS config and I removed raw passwords from Nextcloud quite recently. I think we actually refuse new modules with passwords ending up in the Nix store.

Okay, I'll trust your experience in the subject, as I haven't had enough experience with Nixpkgs to tell the trends. If that is the case and we already make an effort to remove cleartext passwords outright, then I don't mind the PR. My primary concern with this PR in particular lies in the "error out on cleartext passwords" being inconsistent with how the modules currently are in Nixpkgs and how there's no effort to change it. If there is an effort, then sure, go for it. It doesn't fix any of the general UX problems I outlined above, but this is a more general discussion outside of the scope of this particular PR.


So, to recap: if we plan on removing cleartext passwords outright, then I think the best solution at this point would be to assert that the secrets aren't default and assert/warn to encourage using the file provider. Whichever you think is best.
