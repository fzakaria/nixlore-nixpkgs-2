From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: disable no-semantic-interposition on darwin
Date: Sat, 10 Jul 2021 05:09:33 +0000
Message-ID: <129669.c877568404@nixpkgs.nixlore.dev>
In-Reply-To: <129669@nixpkgs.nixlore.dev>
References: <129669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129669#issuecomment-877568404
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that updating bootstrap tools is sufficient to build `stdenv` / `hello`. I updated to 20acd4c4f14040485f40e55c0a76c186aa8ca4f3, which corresponds to hydra build [143075093](https://hydra.nixos.org/build/143075093) and should be very similar to bootstrap tools used by aarch64-darwin. Any build prior to 4a2698221baa64754258e8a24706b4c1aeadf59a (from #121055) should be fine, since we probably don't want to include llvm 11 in this cycle, since that's still in progress in #126411.
