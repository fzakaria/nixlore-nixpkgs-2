From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hackagePackages: dontCheck cryptohash-sha512, dontCheck hnix-store-remote
Date: Thu, 31 Dec 2020 03:07:56 +0000
Message-ID: <108010.rc550384240@nixpkgs.nixlore.dev>
In-Reply-To: <108010.rc550374963@nixpkgs.nixlore.dev>
References: <108010@nixpkgs.nixlore.dev> <108010.rc550374963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108010#discussion_r550384240
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -816,7 +819,7 @@ self: super: {
>    # See https://github.com/haskell-hvr/cryptohash-sha512/pull/3
>    # , https://github.com/haskell-hvr/cryptohash-sha512/issues/4
>    # and https://github.com/haskell-hvr/cryptohash-sha512/pull/5
> -  cryptohash-sha512 = doJailbreak super.cryptohash-sha512;
> +  cryptohash-sha512 = dontCheck (doJailbreak super.cryptohash-sha512);

Yes. It is a still working remnant of an old story.

Since it is a well-known public story I would refresh: 
When `vincenthz` was preamptively deprecating his old working `cryptohash` in favor of the new not fully formed `cryptonite`, somewhere in that time they _talked about something_. `hvr` forked the `cryptohash` and split the project into `cryptohash-*` family of more lightweight packages. In parallel, there was a debacle with the `snoyman`. And with everything, all those went to public boards and records.

No reason to say with the number of things `hvr` has on the plate. The whole `cryptohash-*` family pretty much got abandoned right after and these years rolled on merging of PRs from `phadej` & drive-by people. But it seems `hvr` stopped appearing in the https://github.com/haskell-hvr ~9-10 months ago, IDK his patterns, maybe he goes in the once a year. But probably his participation understandably dropped.

 It seems to many of those projects only he has merge rights, `cryptohash-*` family is most probably RIP as a bunch of other projects there, so you probably can await others from that group.
