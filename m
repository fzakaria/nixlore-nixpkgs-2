From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: add pgo support
Date: Wed, 23 Mar 2022 01:25:16 +0000
Message-ID: <164646.rc832758403@nixpkgs.nixlore.dev>
In-Reply-To: <164646.rc832267714@nixpkgs.nixlore.dev>
References: <164646@nixpkgs.nixlore.dev> <164646.rc832267714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164646#discussion_r832758403
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -164,6 +166,20 @@ buildStdenv.mkDerivation ({
>  
>    inherit src unpackPhase meta;
>  
> +  # add profiling and a second configure phase if we build with pgo

For a regular firefox build you can just set `pgoSupport = false`, the change is quite clean in that regard. This was also the easiest way to implement this change as it reuses most everything and is itself reusable by other consumers.

> Would that introduce a lot of complexity?

Yes, needless complexity as everything is hidden behind the `pgoSupport` flag.

> We need a regular firefox build anyways because pgo will never be reproducible.

You're saying we should stick with a slower browser for reproducibility.'s sake, this make me sad and I don't know how to even respond. Why does `firefox-bin`´get a free pass? How can we ever catch up here?
