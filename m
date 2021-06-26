From: "kolaente" <kolaente@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 21:16:42 +0000
Message-ID: <126531.rc659224814@nixpkgs.nixlore.dev>
In-Reply-To: <126531.rc659165527@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.rc659165527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659224814
X-GitHub-Login: kolaente
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/vikunja/api.nix b/pkgs/servers/web-apps/vikunja/api.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "sha256-A9ZrJlGT2QZ9qPz/9XPgsBJqv1PA9Kb5scnXWzZnosc=";
> +  };
> +
> +  vendorSha256 = "sha256-/vXyZznGxj5hxwqi4sttBBkEoS25DJqwoBtADCRO9Qc=";
> +
> +  # checks need to be disabled because of needed internet for some checks
> +  doCheck = false;
> +

We got rid of the template build step since a while ago.

Not building with mage won't set the version and may fail with sqlite as that needs cgo to work correctly (I guess the test would catch that though) so I think while building with a plain `go build .` (I'm assuming `buildGoModule` does only that?) will probably work, it would be better to switch the build to mage.
