From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeOverridable: Preserve function arguments
Date: Tue, 17 Aug 2021 18:28:50 +0000
Message-ID: <134272.c900533833@nixpkgs.nixlore.dev>
In-Reply-To: <134272@nixpkgs.nixlore.dev>
References: <134272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134272#issuecomment-900533833
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth That doesn’t work. `wrapFirefox browser` is a [`makeOverridable` instance](https://github.com/NixOS/nixpkgs/blob/23485f23ff8536592b5178a5d244f84da770bc87/pkgs/applications/networking/browsers/firefox/wrapper.nix#L358) of a function that takes [a set as an argument](https://github.com/NixOS/nixpkgs/blob/23485f23ff8536592b5178a5d244f84da770bc87/pkgs/applications/networking/browsers/firefox/wrapper.nix#L23-L45). It is not itself an `override` function that can be called either way. It needs to be called the first time before its `override` can be called.

`error: value is a function while a set was expected, at /home/anders/nixpkgs/lib/customisation.nix:69:16`

Let me see if it’s easy to optimize away the performance penalty. If not, I’ll live with the ugly workaround I wrote in mozilla/nixpkgs-mozilla#262.
