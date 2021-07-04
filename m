From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] getdns, stubby: update 1.6.0 -> 1.7.0, 0.3.0 -> 0.4.0
Date: Sun, 04 Jul 2021 19:00:09 +0000
Message-ID: <124783.rc663543651@nixpkgs.nixlore.dev>
In-Reply-To: <124783.patch.8c40cf8e3de8@nixpkgs.nixlore.dev>
References: <124783@nixpkgs.nixlore.dev> <124783.patch.8c40cf8e3de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124783#discussion_r663543651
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

this is IFD unless I am mistaken. Maybe it would be better to include the yaml file in nixpkgs and check during the build that the upstream version and the nixpkgs version of the file are still in sync.
