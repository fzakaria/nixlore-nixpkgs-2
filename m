From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc-arm-embedded: 9-2020-q2-update -> 10-2020-q4-major
Date: Tue, 29 Dec 2020 01:22:30 +0000
Message-ID: <107802.rc549535543@nixpkgs.nixlore.dev>
In-Reply-To: <107802.patch.78a8ccf9610a@nixpkgs.nixlore.dev>
References: <107802@nixpkgs.nixlore.dev> <107802.patch.78a8ccf9610a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107802#discussion_r549535543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc-arm-embedded/10/default.nix b/pkgs/development/compilers/gcc-arm-embedded/10/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    sha256 = {
> +      aarch64-linux = "0spkbh7vnda1w0nvavk342nb24nqxn8kln3k9j85mzil560qqg9l";
> +      x86_64-darwin = "1h5xn0npwkilqxg7ifrymsl7kjpafr9r9gjqgcpb0kjxavijvldy";
> +      x86_64-linux  = "066nvhg5zdf3jvy9w23y439ghf1hvbicdyrrw9957gwb8ym4q4r1";
> +    }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
> +  };
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];

Phases should not be overwritten.
