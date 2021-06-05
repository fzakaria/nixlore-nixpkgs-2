From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: 1.12.0 -> 2.0.0
Date: Sat, 05 Jun 2021 17:17:15 +0000
Message-ID: <125677.rc646014313@nixpkgs.nixlore.dev>
In-Reply-To: <125677.rc645641515@nixpkgs.nixlore.dev>
References: <125677@nixpkgs.nixlore.dev> <125677.rc645641515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125677#discussion_r646014313
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatbuffers/generic.nix b/pkgs/development/libraries/flatbuffers/generic.nix
> @@ -0,0 +1,50 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "flatbuffers";
> +    rev = "v${version}";
> +    inherit sha256;
> +  };
> +
> +  preConfigure = lib.optional stdenv.buildPlatform.isDarwin ''

I removed the `preConfigure` altogether, let's see what happens.
