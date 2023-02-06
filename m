From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix expose forAllSystems
Date: Mon, 06 Feb 2023 18:18:51 +0000
Message-ID: <208020.c1419545100@nixpkgs.nixlore.dev>
In-Reply-To: <208020@nixpkgs.nixlore.dev>
References: <208020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208020#issuecomment-1419545100
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This sounds like a problem that's covered by overlays outputs in flakes.

You are not wrong, but here are the main points:
- Blueprints remove a need for `.overrides`
- Blueprints can be very easily turned into `overlays` or `packages` with simple `mapAttrs`
- I've seen several instances of overlays importing nixpkgs. Blueprints are foolproof in this regard
- I've seen a lot of instances of `callPackage` not being used. Blueprints are foolproof in this regard
- Overlays are disliked by a large chunk of the community due to the billion nixpkgs issue (I assume that's why?)
