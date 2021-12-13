From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] getdns, stubby: update 1.6.0 -> 1.7.0, 0.3.0 -> 0.4.0
Date: Mon, 13 Dec 2021 19:55:45 +0000
Message-ID: <124783.rc768076364@nixpkgs.nixlore.dev>
In-Reply-To: <124783.patch.8c40cf8e3de8@nixpkgs.nixlore.dev>
References: <124783@nixpkgs.nixlore.dev> <124783.patch.8c40cf8e3de8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124783#discussion_r768076364
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/getdns/default.nix b/pkgs/development/libraries/getdns/default.nix
> @@ -1,37 +1,83 @@
> [...]
> +    outputs = [ "out" "stubbyExampleJson" ];
> +
> +    inherit (getdns) src;
> +    sourceRoot = "${getdns.name}/stubby";
> +
> +    nativeBuildInputs = [ cmake libyaml yq ];
> +
> +    buildInputs = [ doxygen getdns openssl systemd ]

doxygen is probably a nativeBuildInput
