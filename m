From: "max-amb" <max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ianny: init at 1.0.0beta.1
Date: Fri, 27 Oct 2023 05:29:34 +0000
Message-ID: <256173.rc1374088402@nixpkgs.nixlore.dev>
In-Reply-To: <256173.rc1344539041@nixpkgs.nixlore.dev>
References: <256173@nixpkgs.nixlore.dev> <256173.rc1344539041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256173#discussion_r1374088402
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ianny/default.nix b/pkgs/applications/misc/ianny/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "c0e519b3258e837184e639eb9174394be700da7f";
> +    hash = "sha256-+z8WXk8x/LHADzhOH6JlSuKDRhNvwrUTyTGcIfHB82k=";
> +  };
> +
> +  cargoHash = "sha256-ieUCWgRumwAW6va8J7OxlQYvQsqGqxYoS9XHpXx++2A=";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ dbus.dev ];

No, after testing I can confirm that the build fails after being unable to find pkg-config (if I remove `nativeBuildInputs = [ pkg-config ];`) and it fails after being unable to find dbus-devel (if `buildInputs = [ dbus.dev ];` is removed)
