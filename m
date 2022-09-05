From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bob: init at 0.5.3
Date: Mon, 05 Sep 2022 18:07:08 +0000
Message-ID: <189832.r1096705679@nixpkgs.nixlore.dev>
In-Reply-To: <189832@nixpkgs.nixlore.dev>
References: <189832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189832#pullrequestreview-1096705679
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The resulting binary returns a wrong value for `bob --version`. I think this is due to this - https://github.com/benchkram/bob/blob/6403a1de16304256725a06bba1522489ed1ccb27/.goreleaser.yml#L12

If `tag` is simply the version, you can use the `ldflags` attribute with `version` instead of `tag`. (also `-s` and `-w` should be used). And, following upstream, we should also set `CGO_ENABLED=0`.

Edit: Here's some documentation about the `ldflags`. Please write back if something is unclear. The docs are not optimal yet. 

https://nixos.org/manual/nixpkgs/unstable/#ssec-go-common-attributes
