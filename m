From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_0: init at 1.0.1
Date: Fri, 11 Dec 2020 20:54:15 +0000
Message-ID: <106454.rc541278821@nixpkgs.nixlore.dev>
In-Reply-To: <106454.patch.bd84125082c1@nixpkgs.nixlore.dev>
References: <106454@nixpkgs.nixlore.dev> <106454.patch.bd84125082c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106454#discussion_r541278821
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6026,6 +6026,9 @@ in
>    nomad_0_12 = callPackage ../applications/networking/cluster/nomad/0.12.nix {
>      buildGoPackage = buildGo114Package;
>    };
> +  nomad_1_0 = callPackage ../applications/networking/cluster/nomad/1.0.nix {
> +    buildGoPackage = buildGo114Package;

For 1.0 this should be bumped to 1.15 instead, as that's what upstream is using for 1.0. I'm not sure what the preference is on letting it use default `buildGoPackage` vs. setting it to `buildGo115Package` - personally I think the second makes more sense since this shouldn't be later automatically bumped to a newer version of go.
