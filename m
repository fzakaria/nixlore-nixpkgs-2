From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 16:07:49 +0000
Message-ID: <221862.rc1141043676@nixpkgs.nixlore.dev>
In-Reply-To: <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.patch.aa4cf231c4d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141043676
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +    url = "https://github.com/pulsar-edit/pulsar/releases/download/v${version}/Linux.pulsar_${version}_amd64.deb ";
> +    name = "${name}.deb";
> +    sha256 = "16k3j9rw0mshv2gfhwrccpn2d2704whw640qjgzwkal0lwjpx49x";
> +  };
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook # Fix error: GLib-GIO-ERROR **: No GSettings schemas are installed on the system
> +  ];

```suggestion
  ] ++ lib.optionals useHunspell [
    nodePackages.asar # We need ASAR to unpack the app.asar file and patch paths
  ];
```
