From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manuf: init at 1.1.5
Date: Sun, 17 Sep 2023 14:30:16 +0000
Message-ID: <255080.rc1328101173@nixpkgs.nixlore.dev>
In-Reply-To: <255080.patch.9b49ad3bb898@nixpkgs.nixlore.dev>
References: <255080@nixpkgs.nixlore.dev> <255080.patch.9b49ad3bb898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255080#discussion_r1328101173
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manuf/default.nix b/pkgs/development/python-modules/manuf/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "manuf";
> +    rev = "${version}";
> +    hash = "sha256-3CFs3aqwE8rZPwU1QBqAGxNHT5jg7ymG12yBD56gTNI=";
> +  };
> +
> +  nativeBuildInputs = [ wireshark-cli ];
> +
> +  prePatch = ''

```suggestion
  postPatch = ''
```
prePatch is really only used for operations that need to be done before the patch phase, such as dos2unix, which converts the file format.
