From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Sun, 08 Oct 2023 23:22:29 +0000
Message-ID: <258328.c1752190090@nixpkgs.nixlore.dev>
In-Reply-To: <258328@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#issuecomment-1752190090
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura I see, but we should still avoid widespread breakage.

I imagine the most used attrs are `rocm-opencl-icd` and `rocm-opencl-runtime`, which `nixos-hardware` references. How about we alias only those two, you can even add a warning if you'd like, and leave the others as `throw`?

This way, most people's NixOS configs don't break, people get a warning that they should move, and other less common uses are forced to migrate to the new schema.

c.f. https://sourcegraph.com/search?q=context:global+lang:Nix+-repo:%5Egithub%5C.com/NixOS/nixpkgs%24+-repo:%5Egithub%5C.com/nixos-rocm/nixos-rocm%24++rocm&patternType=standard&sm=1&groupBy=repo
