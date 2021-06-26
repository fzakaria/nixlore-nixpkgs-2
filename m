From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sat, 26 Jun 2021 13:01:56 +0000
Message-ID: <126531.rc659165527@nixpkgs.nixlore.dev>
In-Reply-To: <126531.patch.87619729b918@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev> <126531.patch.87619729b918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#discussion_r659165527
X-GitHub-Login: jtojnar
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

According to [build instructions](https://vikunja.io/docs/build-from-sources/), it should be built with Mage ([example](https://github.com/jtojnar/nixfiles/blob/28a348c486e749f15be23f59e7cbea8efb08378f/pkgs/vikunja/vikunja-api/default.nix)). I am surprised this even builds – in the past, I had to [build templates](https://kolaente.dev/vikunja/api/issues/134).
