From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] go1.16: remove
Date: Wed, 13 Apr 2022 17:15:00 +0000
Message-ID: <168480.rc849717779@nixpkgs.nixlore.dev>
In-Reply-To: <168480.rc849461422@nixpkgs.nixlore.dev>
References: <168480@nixpkgs.nixlore.dev> <168480.rc849461422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168480#discussion_r849717779
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -120,5 +120,7 @@ in buildBazelPackage rec {
>      license = licenses.asl20;
>      maintainers = with maintainers; [ andrew-d ];
>      platforms = [ "x86_64-linux" ];
> +    # the version we have right now does not compile with go 1.17
> +    broken = true;

Can you bump it? I think I tried and it was non-trivial. IMO this is the maintainer's (@andrew-d) job not ours.

The release is ~10 months out of date, with a software that releases _very often_, looking at https://github.com/google/gvisor/tags.
