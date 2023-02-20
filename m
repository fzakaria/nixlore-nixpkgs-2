From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix build blocked by deadlocked python tests
Date: Mon, 20 Feb 2023 00:02:08 +0000
Message-ID: <217247.c1436138194@nixpkgs.nixlore.dev>
In-Reply-To: <217247@nixpkgs.nixlore.dev>
References: <217247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217247#issuecomment-1436138194
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A futex can only be used to communicate with child processes until they `exec`, and Nix always `exec`s the builder, so Nix can not be involved in this deadlock.
I'll move this issue to nixpkgs.
