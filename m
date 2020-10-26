From: "aditsachde" <aditsachde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: dns not working (reply from unexpected source)
Date: Mon, 26 Oct 2020 03:47:05 +0000
Message-ID: <98766.c716286566@nixpkgs.nixlore.dev>
In-Reply-To: <98766@nixpkgs.nixlore.dev>
References: <98766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98766#issuecomment-716286566
X-GitHub-Login: aditsachde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martijnjanssen k3s specifies a [list of ports](https://rancher.com/docs/k3s/latest/en/installation/installation-requirements/#networking) that need to be opened, and I don't think they're defined in the k3s [module](https://github.com/NixOS/nixpkgs/blob/fcf547d0e23b4be19fdd877a1e31dff0d0b0498d/nixos/modules/services/cluster/k3s/default.nix). `Chain nixos-fw` does not include accept rules for UDP 8472, which is the port used for in-cluster communication, so that's probably why disabling the firewall rule fixes it. If doing that solves your issue, we should probably also add those to the k3s module. (Maybe we should open another more general issue to try and work out the kinks in k3s)
