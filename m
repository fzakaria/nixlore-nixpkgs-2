From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Fri, 10 Jun 2022 20:10:13 +0000
Message-ID: <167249.rc894857229@nixpkgs.nixlore.dev>
In-Reply-To: <167249.rc889676503@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.rc889676503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r894857229
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    requests
> +    stem
> +    waitress
> +  ];
> +
> +  # Disable tests because they require network connection
> +  doCheck = false;
> +

Hello @FliegendeWurst ,
I am still not sure what do you exactly mean here.

Should I keep the `doCheck = false` and just add `passthru.tests = nixosTests.whoogle-search;` ? I already tried that (https://github.com/seberm/nixpkgs/commit/2d32b7b6786ce281d5c39747cb156d00a47340d1), but it seems the passthru option is not effective at all.
