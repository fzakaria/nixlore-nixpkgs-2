From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 09 Nov 2023 11:31:40 +0000
Message-ID: <225513.c1803659745@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1803659745
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But you could (unless I'm not seeing something) replace those chunks of Nix with a single `json.dump`

FWIW what you describe sort of already exists for the Julia sources; see the `closureYaml` attr. In principle you could take what happens in `sources_nix.py` to produce `julia-sources.nix` and do all that processing in Nix--but I wouldn't particularly want to attempt it.

The artifacts side of things is even more complex. I think the refactor you describe could be done, but most of the meat would have to stay in Python (for example, using `subprocess` to invoke Julia subprocesses). I think you'd end up with an extra step and not much extra clarity to show for it, because `generic.nix` would be fairly short.
