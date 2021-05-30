From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] virtualization: Add enable options for amazon modules.
Date: Sun, 30 May 2021 02:11:19 +0000
Message-ID: <124925.c850927984@nixpkgs.nixlore.dev>
In-Reply-To: <124925@nixpkgs.nixlore.dev>
References: <124925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124925#issuecomment-850927984
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blame me for the bad design / architecture in this patch set.

Some review would be appreciated over the option & file names; `modules/profiles` doesn't have any other files with enable options (or options at all) and trying to keep backwards compatibility with modules that lack disable functionality is tricky.

For breakage with this patch set, you'd have to not be using `modules/virtualisation/amazon-image.nix` but still import `modules/virtualisation/amazon-init.nix` or `modules/virtualisation/ec2-data.nix` directly (e.g. not through `modules/virtualisation/openstack-config.nix`). I don't think this should be a problem.

`amazon-options.nix` could probably be merged into `amazon-config.nix`, but this was not done here.

@ILikePizza555 also brought up copying & pasting relevant parts of `modules/profiles/headless.nix` into use sites instead of controlling it with options, but this was left out to discuss first. An example for its deprecation would be how it disabled serial TTYs by default, despite that not being harmful to EC2 recovery. Future options added there could effect a range of services without the implications being thought through properly.

I think adding enable options to modules that always configure once in a module set is worth pursuing, but that's a larger NixOS/Nixpkgs convention change that should be discussed.
