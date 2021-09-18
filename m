From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tsm-client package: broken on 20.09 due to "patchelf: unsupported overlap of SHT_NOTE and PT_NOTE"
Date: Sat, 18 Sep 2021 09:23:15 +0000
Message-ID: <106257.c922247382@nixpkgs.nixlore.dev>
In-Reply-To: <106257@nixpkgs.nixlore.dev>
References: <106257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106257#issuecomment-922247382
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


With https://github.com/NixOS/nixpkgs/pull/135477 the branch `staging-next` got merged into `master`.  This includes an update to `patchelf` version 0.13 in commit https://github.com/NixOS/nixpkgs/commit/46398325f5ad6a733c116e21dd3baa8b73220f9c .  That update should fix the issue at hand.  I successfully tested `tsm-client` 8.1.8.0 with recent unstable commit ff748a82a5fff004c952f32eacd64604a6f4036f .  However, I don't expect `patchelf` updates to be backported to NixOS 21.05 (let alone 20.09).

Given the opportunity, I filed a pull request to update `tsm-client` to the latest version: https://github.com/NixOS/nixpkgs/pull/138386 .  I intend to file another pull request for NixOS 21.05 which backports the update and also includes the patchelf workaround from https://github.com/NixOS/nixpkgs/pull/106340 .  However, to avoid duplicate work, I will wait until https://github.com/NixOS/nixpkgs/pull/138386 gets accepted.

Dear @florianjacob, sorry it took so long until it got fixed.  Can you verify that `tsm-client` now works for you in `nixos-unstable` channel?  If you can spare the time, maybe you can also test the changes in https://github.com/NixOS/nixpkgs/pull/138386 in your environment and post a review there.
