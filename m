From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdx-license-list-data: 3.15 -> 3.16
Date: Mon, 21 Feb 2022 21:23:28 +0000
Message-ID: <159182.c1047238457@nixpkgs.nixlore.dev>
In-Reply-To: <159182@nixpkgs.nixlore.dev>
References: <159182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159182#issuecomment-1047238457
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes shipping all formats in one package would be _really_ complete but it gets quite big!
`nix path-info` tells me ~177MB.
We probably don't want to pull that on every `platformio` install.

Nix has a really elegant solution for this : multi-outputs derivations.
With one output for each format, `platformio` would only need to have `spdx-license-list-data.json` in its build inputs and ignore the rest.

I'm trying to write such a derivation on my end, but it's not working yet.
