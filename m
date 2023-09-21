From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replaceStdenv & pyhton & old gccStdenv & gcc10Stdenv
Date: Thu, 21 Sep 2023 07:16:01 +0000
Message-ID: <256433.c1728988952@nixpkgs.nixlore.dev>
In-Reply-To: <256433@nixpkgs.nixlore.dev>
References: <256433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256433#issuecomment-1728988952
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that the error is coming from the standard bootstrapping(`pkgs/stdenv/linux/default.nix`) means that it's replacing the version earlier than the custom stage

The `default-gcc-version = 10;` should be added here https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/custom/default.nix  so it's the last stage and does not cause bootstrapping changes , just add it above or below the stdenv override.
