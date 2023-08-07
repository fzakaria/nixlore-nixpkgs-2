From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kernel: fix passthru.tests
Date: Mon, 07 Aug 2023 12:50:31 +0000
Message-ID: <247520.rc1285822318@nixpkgs.nixlore.dev>
In-Reply-To: <247520.rc1285484379@nixpkgs.nixlore.dev>
References: <247520@nixpkgs.nixlore.dev> <247520.rc1285484379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247520#discussion_r1285822318
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -21,7 +21,7 @@ let
>      if isAttrs val
>      then
>        if hasAttr "test" val then callTest val
> -      else mapAttrs (n: s: discoverTests s) val
> +      else mapAttrs (n: s: if n == "passthru" then s else discoverTests s) val

I agree this isn't a great solution. It's really more of a workaround and I don't like adding special cases like this but I don't really see another way without refactoring the entire tests infrastructure which I don't feel comfortable doing and even you doing it would take quite some time (see #176557).

By using "passthru" as the special attribute's name, I hope to make it somewhat clear that it's intended for passing through values rather than exposing tests. Do you have a better name for it?

All this should change is that anything organised under a `passthru` isn't discovered as a test. My hope is that no Nixpkgs contributor, knowing the meaning of passthru in mkDerivation, would organise an actual test under "passthru", only values for, well, passing through.
