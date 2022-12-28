From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix expose forAllSystems
Date: Wed, 28 Dec 2022 13:50:05 +0000
Message-ID: <208020.c1366667010@nixpkgs.nixlore.dev>
In-Reply-To: <208020@nixpkgs.nixlore.dev>
References: <208020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208020#issuecomment-1366667010
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `systems.flakeExposed` is arbitrary and the remaining logic is `lib.genAttrs`, I don't think combining the two into a single function is the right thing to do. The configuration and the generic logic shouldn't be coupled like that.

Other people's objections also still apply, see:
 - Duplicate of https://github.com/NixOS/nixpkgs/pull/171864
 - Duplicate of #155709

Please use `genAttrs systems.flakeExposed` instead of `forAllSystems`. I'm sorry.
