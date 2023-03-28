From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/eval-config: add buildPlatform attribute set
Date: Tue, 28 Mar 2023 13:09:43 +0000
Message-ID: <221624.c1486859612@nixpkgs.nixlore.dev>
In-Reply-To: <221624@nixpkgs.nixlore.dev>
References: <221624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221624#issuecomment-1486859612
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think I understand the motivation for this, could you elaborate a little bit?

Sorry for the later response. I had a hard two weeks.

Anyway, the point is to allow simple-to-use specification of build platform for flakes. Currently, flakes provide packages in an attribute set where the user chooses the build platform (or it is auto-chosen by nix). In the case of NixOS, this is not simply possible without a little bit of Nix (extending with a module that sets the build platform).  The point of this is to provide the ability to specify the build platform just simply by path while supported platforms are the same as for packages.

From my point of view the host platform is something that is given for the specific NixOS configuration while the build platform should be more on the user. I do not want to hard-code that you have to use `x86_64-linux` for example because that prevents NixOS building on other platforms (what if you have aarch64 laptop?). The result is that build platform is up to the user and when flakes are used I can't even decide which is the native platform to set a reasonable default. I have to choose something and default is that NixOS fallbacks on host and build platforms being the same.

One of possible usages is here https://gitlab.com/Cynerd/nixturris/-/blob/master/flake.nix#L46. I use it in NixTurris as well as in my personal flake to cross-compile NixOS for armv7l and aarch64 systems. The NixTurris is the only repository that converts NixOS to packages, I build others directly (https://gitlab.com/Cynerd/nixos-personal/-/blob/master/tools/common.sh#L82).

This is more or less just a suggestion as I wrote. Feel free to suggest a better solution, but my issue is that I want to be more generic about the build platform.
