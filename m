From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Mon, 22 May 2023 09:11:39 +0000
Message-ID: <226088.c1556848638@nixpkgs.nixlore.dev>
In-Reply-To: <226088@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#issuecomment-1556848638
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the main problem is that it's not clear any longer how to detect whether the user intends to manage their configuration declaratively. Previously we could test each of `folders`, `devices` and `extraOptions`, but with this PR `extraOptions` gets moved into `settings` which has default values so we can't just check that `settings != {}`. Maybe we could check `options.services.syncthing.settings.isDefined` or something but I'm not sure and I don't have time to check.

This check is important to avoid destroying users' imperatively configured folders and devices (see the original motivation for https://github.com/NixOS/nixpkgs/pull/62157).

Beyond that, as mentioned in https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1556770616, I am not convinced we need to move `folders` and `devices` at all. Putting them inside `settings` seems to just complicate things for users and developers. I don't think anything prevents us from adding `freeformType`s to the existing options.
