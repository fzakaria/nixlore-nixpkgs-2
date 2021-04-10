From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: improve zfs/docker support
Date: Sat, 10 Apr 2021 20:19:04 +0000
Message-ID: <118801.r632950150@nixpkgs.nixlore.dev>
In-Reply-To: <118801@nixpkgs.nixlore.dev>
References: <118801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118801#pullrequestreview-632950150
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a better default. I also think there might be an edge case where this is a backwards incompatible change, so maybe we want a release note.

Specifically, before someone could have the following setup:

1. Use zfs for boot
2. Create a zvol for /var/lib/rancher, mount it, format it ext4
3. Use k3s without docker / with ext4+overlay on top of that zvol

If someone were running with that configuration, I suspect this change would do the wrong thing, in that k3s's containerd would get "orphaned" and pods would get duplicated.

I don't know if anyone might have actually had that setup. It seems a bit unlikely, so perhaps release note will be enough. We could tell zfs users to explicitly set `k3s.docker = false` if they have are using k3s currently without docker, since I think that's sufficient to keep the setup I describe above working.

Aside, I verified the k3s test we've got (`nix-build nixos/tests/k3s.nix`) still passes on this change. Not that it's testing anything in this change, since the test vm doesn't use zfs.
