From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_10-bin, julia_16-bin: add x86_64-darwin support
Date: Sun, 15 Jan 2023 18:04:26 +0000
Message-ID: <123394.c1383214361@nixpkgs.nixlore.dev>
In-Reply-To: <123394@nixpkgs.nixlore.dev>
References: <123394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123394#issuecomment-1383214361
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @iFreilicht , I haven't been active in the Julia package for a few months now but IIUC that sounds like an appealing path forward IMHO! There's been a looming question of how to handle BinaryBuilder packages within Nix (https://github.com/NixOS/nixpkgs/issues/20649), and this kind of solution might allow us to "kill two birds with one stone." IIUC this sounds quite similar to how we currently handle bazel packages in Nix: stage 1 pulls dependencies using a [fixed-output derivation](https://discourse.nixos.org/t/using-fixed-output-paths-for-a-derivation/6338/2), and stage two completes the source build based on the output of stage 1. 

So yeah I'd say go for it -- sounds promising! @ninjin is a real pro with this stuff... I'd be curious to hear their thoughts as well?
