From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mx-puppet-discord: init at 2021-01-22
Date: Mon, 26 Apr 2021 00:19:54 +0000
Message-ID: <119510.rc619905263@nixpkgs.nixlore.dev>
In-Reply-To: <119510.patch.e14e57fb1989@nixpkgs.nixlore.dev>
References: <119510@nixpkgs.nixlore.dev> <119510.patch.e14e57fb1989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119510#discussion_r619905263
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mx-puppet-discord/default.nix b/pkgs/servers/mx-puppet-discord/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  myNodePackages = import ./node-composition.nix {
> +    inherit pkgs nodejs;
> +    inherit (stdenv.hostPlatform) system;
> +  };
> +
> +in myNodePackages.package.override {
> +  inherit src;
> +  nativeBuildInputs = [ nodePackages.node-pre-gyp pkgconfig ];

```suggestion
  nativeBuildInputs = [ nodePackages.node-pre-gyp pkg-config ];
```
