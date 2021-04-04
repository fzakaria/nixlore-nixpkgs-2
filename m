From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: fix checkInputs leakage into runtime dependencies
Date: Sun, 04 Apr 2021 10:03:08 +0000
Message-ID: <118452.c813006581@nixpkgs.nixlore.dev>
In-Reply-To: <118452@nixpkgs.nixlore.dev>
References: <118452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118452#issuecomment-813006581
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Completely get the issue, and I like to get it fixed as well. It is just not so easy.

`checkInputs` used to be a Python thing, but then got added to the `stdenv`. The `checkInputs` are added to `nativeBuildInputs`, and then the hook setting up `PYTHONPATH` does its thing. Clearly, for Python we prefer not to have the inputs merged, however, not merging them means we also need to set up `PATH` in the `checkPhase`. So, one possible solution could be to revert the change in `stdenv` adding `checkInputs` to `nativeBuildInputs`. This will break every tested Python package, however, if we at that time introduce a hook that sets up `PATH` and `PYTHONPATH` it will probably be fine again. Worth a shot.

My preferred solution is to separate wheel building, installing and testing into three derivations. However, this requires you to pass the attributes to the correct builders, but frankly, without structured attributes, I don't see that happening.
