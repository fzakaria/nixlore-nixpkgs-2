From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine64: improve Darwin support
Date: Fri, 22 Apr 2022 12:06:26 +0000
Message-ID: <160256.c1106448423@nixpkgs.nixlore.dev>
In-Reply-To: <160256@nixpkgs.nixlore.dev>
References: <160256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160256#issuecomment-1106448423
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This never worked on Hydra: https://hydra.nixos.org/job/nixpkgs/trunk/wine64.x86_64-darwin/all
> 
> (I just noticed; I'm not interested in this combination.)

MoltenVK requires Xcode to build on x86_64-darwin due needing a newer SDK. I can open a PR to disable building on Hydra, so that doesn’t happen. I can also disable Vulkan by default on Darwin for Wine, so users can get a cached build (but with no Vulkan support).

Once a newer SDK is available (at least 11.0), I can switch the MoltenVK derivation to use that. The derivation is written with using `xcbuild` in mind, but it only works on aarch64-darwin.
