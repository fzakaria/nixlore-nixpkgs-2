From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave-kernel: 0.32.0 -> 0.34.2
Date: Sat, 16 Apr 2022 21:00:25 +0000
Message-ID: <164189.c1100754069@nixpkgs.nixlore.dev>
In-Reply-To: <164189@nixpkgs.nixlore.dev>
References: <164189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164189#issuecomment-1100754069
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just as a heads up to anyone testing it, @thomasjm made a small error in their testing code, they accidentally imported from their nix path instead of from the current directory.

```
$(nix-build -E 'with import ./. {}; jupyter.override { definitions = { octave = octave-kernel.definition; }; }')/bin/jupyter-notebook
```

I'm not too sure how to do an equivalent thing with the nix3 interface, so live with logs :p
