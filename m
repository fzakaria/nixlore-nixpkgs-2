From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] getdns, stubby: update 1.6.0 -> 1.7.0, 0.3.0 -> 0.4.0
Date: Mon, 13 Dec 2021 19:43:34 +0000
Message-ID: <124783.rc768067547@nixpkgs.nixlore.dev>
In-Reply-To: <124783.rc663543651@nixpkgs.nixlore.dev>
References: <124783@nixpkgs.nixlore.dev> <124783.rc663543651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124783#discussion_r768067547
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/getdns/default.nix b/pkgs/development/libraries/getdns/default.nix
> @@ -1,37 +1,83 @@
> [...]
> +    postInstall = ''
> +      yq \
> +        < $NIX_BUILD_TOP/$sourceRoot/stubby.yml.example \
> +        > $stubbyExampleJson
> +    '';
> +
> +    passthru.settingsExample = with builtins;
> +      fromJSON (readFile stubby.stubbyExampleJson);

ok makes sense.
