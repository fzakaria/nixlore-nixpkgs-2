From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd journal remote and related
Date: Thu, 01 Sep 2022 14:41:53 +0000
Message-ID: <189277.rc960742779@nixpkgs.nixlore.dev>
In-Reply-To: <189277@nixpkgs.nixlore.dev>
References: <189277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189277#discussion_r960742779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/systemd-journal-remote/generate-certs.nix b/nixos/tests/common/systemd-journal-remote/generate-certs.nix
> @@ -0,0 +1,36 @@
> [...]
> +}:
> +let
> +  conf = import ./snakeoil-certs.nix;
> +  inherit (conf) clientDomain serverDomain;
> +in mkDerivation {
> +  name = "test-certs";
> +  buildInputs = [ minica ];
> +  phases = [ "buildPhase" "installPhase" ];

```suggestion
```
please disable unused phases with dontBuild or similar.
