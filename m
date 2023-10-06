From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Fri, 06 Oct 2023 18:15:13 +0000
Message-ID: <199705.c1751213775@nixpkgs.nixlore.dev>
In-Reply-To: <199705@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#issuecomment-1751213775
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg detected this issue:

> error: The macOS linux builder should not need a stateVersion to be set, but a module
> has accessed stateVersion nonetheless.
> Please inspect the trace of the following command to figure out which module
> has a dependency on stateVersion.
>
> nix-instantiate --attr darwin.linux-builder --show-trace

Why are NixOS module files referenced by macOS? Do I have to add `!stdenv.isDarwin` predicates all over?
