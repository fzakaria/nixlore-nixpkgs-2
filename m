From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mandoc: manpath and makewhatis fixes
Date: Sun, 14 Jan 2024 11:11:53 +0000
Message-ID: <246923.c1890920824@nixpkgs.nixlore.dev>
In-Reply-To: <246923@nixpkgs.nixlore.dev>
References: <246923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246923#issuecomment-1890920824
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bisect says 4f3e29f3a3d6f1a115b23ba8fd5dd560b825d6d8 `nixos/mandoc: use MANPATH environment variable` broke evaluation of `nixosTests.documentation` test:


>        … while evaluating attribute 'optionsJSON' of derivation 'documentation-check'
> 
>          at /home/slyfox/dev/git/nixpkgs-master/nixos/modules/misc/documentation/test.nix:42:43:
> 
>            41| {
>            42|   inherit (sys.config.system.build.manual) optionsJSON;
>              |                                           ^
>            43| } ''
> 
>        error: The option `environment.profileRelativeSessionVariables' does not exist. Definition values:

 So this test uses a subset of nixos modules?
