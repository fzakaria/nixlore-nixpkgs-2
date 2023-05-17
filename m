From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Wed, 17 May 2023 20:28:54 +0000
Message-ID: <232458.c1552032596@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-1552032596
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela Ah, sorry! I had actually been running `nix-shell ./. -p cudatoolkit --command nsys-ui` from a local nixpkgs checkout, and so I assumed I was using master. But it seems like this did not have the intended effect (https://github.com/NixOS/nix/issues/459) and I was instead using the system nixpkgs channel version (which is 897876e).

Using the correct command,

```
NIX_PATH=nixpkgs=. nix-shell -p cudatoolkit --command nsys-ui
```

it works as expected! (with or without `--pure`). So it seems as if this has already been fixed in master. Thanks for your response, and apologies for the noise.
