From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Wed, 06 Sep 2023 08:58:28 +0000
Message-ID: <225513.c1707946115@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1707946115
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Furthermore, we should have an interface to patch the packages through UUID/name of package.

There is already the `packageOverrides` argument which allows you to override by name.

> extending the depot is also needed. https://github.com/JuliaCN/Julia2Nix.jl/blob/main/nix/julia2nix/entrypoints/default.nix#L36

Yes, the API you link looks like the second option I mentioned. Indeed, either option would probably involve putting these overrides in the depot where Julia's normal artifact override logic can find them. That's more of an implementation detail though, the more important thing for us to decide on is the API. I would probably favor passing a string with `Overrides.toml` contents, but curious what other people think.

Of course, in general it would be better to resolve artifact overrides earlier in the process, to avoid fetching artifacts that we're not actually going to use. I'm not sure if it's possible to avoid that in all cases though, as artifacts are sometimes addressed by their actual hash. This consideration might also inform the API choice.
