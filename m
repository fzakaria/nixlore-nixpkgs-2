From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Thu, 17 Nov 2022 12:55:54 +0000
Message-ID: <199599.c1318595504@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1318595504
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, in a good situation if the set of packages implied by your configuration does not change, you can just rebuild offline and change whatever configs. It is broken from time to time, sometimes leading to complaints.

If this is a property we want to uphold for nixpkgs/NixOS, then it needs to be properly formulated and documented as a policy. I don't think it's fair to try and push what is basically your *preference* as a reviewer to new contributors trying to improve the state of a mostly unmaintained (but critical) part of NixOS.

FWIW this is the first time I hear anyone complaining about having to download stdenv as part of a config rebuild... there's so many things on NixOS that end up fetching stdenv randomly that it's basically cached anywhere I use Nix tooling regularly.

(Also, if we have any NixOS module that registers SUID wrappers but also doesn't have NixOS tests being built by Hydra... that sounds to me like a testing gap that should be addressed.)
