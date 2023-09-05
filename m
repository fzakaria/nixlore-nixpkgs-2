From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chia: 1.7.0 -> 2.0.1
Date: Tue, 05 Sep 2023 13:00:46 +0000
Message-ID: <252913.c1706576939@nixpkgs.nixlore.dev>
In-Reply-To: <252913@nixpkgs.nixlore.dev>
References: <252913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252913#issuecomment-1706576939
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, so, what I usually do is copy over the (minimum required subset of) derivations I have in `lourkeur/chia.nix` and fix anything that comes up. This time around there's an additional difficulty because of https://github.com/NixOS/nixpkgs/issues/253131. The main reason `doCheck` is off here is because the test suite is heavy, but maybe we can do `pythonImportsCheck`? Hopefully it catches both import issues and dependency issues. Do you have a moment to test that?
