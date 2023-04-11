From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Tue, 11 Apr 2023 20:46:09 +0000
Message-ID: <221652.rc1163313115@nixpkgs.nixlore.dev>
In-Reply-To: <221652.patch.6d777202f4e4@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev> <221652.patch.6d777202f4e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#discussion_r1163313115
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/bin.nix b/pkgs/development/python-modules/triton/bin.nix

Just an update: we have just [merged](https://github.com/NixOS/nixpkgs/pull/222273) a source-build of triton into a different location. It happens to be `pkgs/development/python-modules/openai-triton/default.nix`.I think moving this all over to `openai-triton/` is the easiest way to go from here

Btw, I think we should keep a `-bin` version of triton as well, because there are differences between that and our source-build. For one thing, upstream has already moved to llvm17, and we're only using llvm15 at the moment. So it's good to have both
