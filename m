From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: switch from 14.x to 16.x to keep up with the lts release
Date: Thu, 30 Dec 2021 21:29:33 +0000
Message-ID: <142915.c1003187058@nixpkgs.nixlore.dev>
In-Reply-To: <142915@nixpkgs.nixlore.dev>
References: <142915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142915#issuecomment-1003187058
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify. I think that if intention of this PR was to update nodejs version things defined within `nodePackages` are using I don't think it accomplished that. This updated nodejs version for everything which uses `nodejs` attribute directly but I think `nodePackages` are using explicit attribute name which was updated in https://github.com/NixOS/nixpkgs/pull/149120 to version 14. Anyway take this with grain of salt - I did not check the code base this is just based on my memories of working with that part of nixpkgs about a year ago.

In order to update nodejs version for things that use node2nix we need to wait for support upstream. Current highest version node2nix supports is 14. However this should update nodejs for derivations that don't depend on node2nix (don't use npm dependecies, just node).
