From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird-sequoia: init 91.4.1+1.2.1
Date: Thu, 06 Jan 2022 17:14:04 +0000
Message-ID: <153590.rc779709462@nixpkgs.nixlore.dev>
In-Reply-To: <153590.patch.afb9ca6df4a6@nixpkgs.nixlore.dev>
References: <153590@nixpkgs.nixlore.dev> <153590.patch.afb9ca6df4a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153590#discussion_r779709462
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/sequoia.nix b/pkgs/applications/networking/mailreaders/thunderbird/sequoia.nix
> @@ -0,0 +1,46 @@
> [...]
> +      maintainers = with maintainers; [ puzzlewolf ];
> +    };
> +
> +    propagatedBuildInputs = [
> +      sequoia-octopus-librnp
> +    ];
> +
> +    buildCommand = ''

I'm still not very sure if using `buildCommand` is the best idea. The original Thunderbird basically overrides Firefox expression which uses `stdenv.mkDerivation` builder. I assume that overriding `buildCommand` of that builder isn't recommended by the manual. What can be done is overriding `postFixup`. An advantage would be cleaner override behavior (one wouldn't need to override `thunderbird` and pass it to the `thunderbird-sequoia`, but do it directly). The only downside I see is the need to rebuild Thunderbird, but only until the package lands in the nixpkgs binary cache. Anyway, the need to use `buildCommand` should be cleanly explained here.
