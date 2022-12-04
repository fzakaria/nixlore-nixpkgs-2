From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calico-various,calicoctl,confd-calico: init at 3.24.5
Date: Sun, 04 Dec 2022 10:17:26 +0000
Message-ID: <203932.r1203629930@nixpkgs.nixlore.dev>
In-Reply-To: <203932@nixpkgs.nixlore.dev>
References: <203932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203932#pullrequestreview-1203629930
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should specify `ldflags` for all packages: the complicated part is that they [differ a lot](https://github.com/projectcalico/calico/search?q=ldflags). The bare minimum should be `[ "-s" "-w" ]` as per #177698. 

You should also declare `meta.mainProgram` so that it would be possible to run these packages via `nix run nixpkgs#calico-foobar`.
