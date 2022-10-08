From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxker: init at v0.1.5
Date: Sat, 08 Oct 2022 22:59:27 +0000
Message-ID: <195111.rc990705820@nixpkgs.nixlore.dev>
In-Reply-To: <195111.patch.61309fba90d7@nixpkgs.nixlore.dev>
References: <195111@nixpkgs.nixlore.dev> <195111.patch.61309fba90d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195111#discussion_r990705820
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oxker/default.nix b/pkgs/applications/misc/oxker/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha256 = "sha256-NcYJaAfQscuk1qic82SDtAWwX49ZEIiB2QK6p29owmw=";
> +  };
> +
> +  cargoSha256 = "sha256-X5ldZntELBx1bFTsj1CRuUgVELyZlVfVnL981wn1s4E=";
> +
> +  cargoPatches = [
> +    ./add-Cargo.lock.patch
> +  ];

the crate version has a `Cargo.lock`, which we can use to omit the patch
```suggestion
  src = fetchCrate {
    inherit pname version;
    sha256 = "sha256-OhXU61F8XK5ts4GwDUkFv4+FGNFUmJJ9ooRS9/D0yvQ=";
  };

  cargoSha256 = "sha256-ldf0XYBhxLL2v0+yBX9Dqq8kYgJZ2f4Lor+rUA0/47E=";
```
