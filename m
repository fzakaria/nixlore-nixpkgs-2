From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: fix platform check
Date: Sun, 22 Oct 2023 11:46:37 +0000
Message-ID: <260068.c1774071981@nixpkgs.nixlore.dev>
In-Reply-To: <260068@nixpkgs.nixlore.dev>
References: <260068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260068#issuecomment-1774071981
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cargo will never need to link for the target platform — that'd be for the package being built to do at runtime.

This is a setup hook, which means it goes in `nativeBuildInputs`, so `stdenv.targetPlatform` actually refers to the `hostPlatform` of the package in which the hook appears.
