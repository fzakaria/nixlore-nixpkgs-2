From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 09 Nov 2023 10:12:26 +0000
Message-ID: <225513.c1803541266@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1803541266
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we're not actually exposing any Julia environment derivations at the top level,
> callCabal2Nix

👍🏻 

> I don't think I understand this one. artifactsNix already generates a Nix file which you could open in your editor if you want.

...a `.nix` file in the `/nix/store`, if I'm on the same page.

What I mean is that the python script contains some pieces of Nix code and the only way to run a syntax check on is to actually build a sample package. But you could (unless I'm not seeing something) replace those chunks of Nix with a single `json.dump` (which we trust to produce a valid JSON), and then pass the json contents to some `pkgs/development/julia-modules/generic.nix`. This `generic.nix` could then be reviewed (linted, autoformatted) independently, without any builds
