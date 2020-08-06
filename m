From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osm-cli: init at 0.1.0
Date: Thu, 06 Aug 2020 15:10:19 +0000
Message-ID: <94748.c669988396@nixpkgs.nixlore.dev>
In-Reply-To: <94748@nixpkgs.nixlore.dev>
References: <94748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94748#issuecomment-669988396
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danieldk I arranged it that way because I think there may ultimately be multiple subpackages under this project, such as the [controller](https://github.com/openservicemesh/osm/tree/main/cmd/osm-controller).

I see. Wouldn't it make more sense to have a single package `osm` that installs both the controller and CLI, since they are part of the same source package?

If not, I'd put this derivation in `pkgs/applications/networking/cluster/osm/cli.nix` and then later factor out the common parts into a `generic.nix`. Then the controller could be in `controller.nix`.

But it seems most logical to have just a single package with both, unless there are very good reasons against that.
