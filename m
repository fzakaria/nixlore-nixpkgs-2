From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Mon, 23 May 2022 15:14:27 +0000
Message-ID: <174072.rc879576854@nixpkgs.nixlore.dev>
In-Reply-To: <174072.patch.f758d33d2740@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.patch.f758d33d2740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r879576854
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libimobiledevice-glue/default.nix b/pkgs/development/libraries/libimobiledevice-glue/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "libimobiledevice";
> +    repo = pname;
> +    rev = "d2ff7969dcd0a12e4f18f63dab03e6cd03054fcb";
> +    hash = "sha256-BAdpJK6/iUKCNYLaCJQo0VK63AdIafO8wGbNhnvEc/o=";
> +  };
> +
> +  outputs = [ "out" "dev" ];

We prefer having outputs between `version` and `src` to make it immediately obvious that this is a multiple output derivation, see https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md.
