From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add systemverilog plugin to yosys
Date: Mon, 22 Aug 2022 02:33:27 +0000
Message-ID: <173225.rc950957498@nixpkgs.nixlore.dev>
In-Reply-To: <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
References: <173225@nixpkgs.nixlore.dev> <173225.patch.3db955db9188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173225#discussion_r950957498
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/surelog/default.nix b/pkgs/applications/science/logic/surelog/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +, libuuid
> +, openjdk11
> +, gperftools
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "Surelog";
> +  version = "2022.05.15";

For Version number: Surelog actually has a built-in version number
(https://github.com/chipsalliance/Surelog/blob/120a9d89001c8ecc2c63fdabee56538476c6f9f7/src/CommandLine/CommandLineParser.cpp#L66 ), which gets advanced every now and then.

..and that is what I am using in #185626 (which I'll abandon if we can get your change submitted).

Unfortunately, it is not tagged there in github yet with that version number, so currently we have to manually get it out of there, but I hope that tagging happens upstream soon.

So in order to avoid some weird version jump later (2022.xx.yy -> 1.36, which is a weird ordering as 2022 >> 1.), maybe we should now start using that version ? Meanwhile I attempt to get upstream to add the tags, so that it might make things simpler here in the future.

It might also not be problematic at all to have weird version changes, so we can also wait until that upstream tagging is happening.

Up to you.
