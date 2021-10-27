From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: 361.0.0 -> 362.0.0
Date: Wed, 27 Oct 2021 18:55:02 +0000
Message-ID: <143074.rc737757825@nixpkgs.nixlore.dev>
In-Reply-To: <143074.patch.6bc1c211491a@nixpkgs.nixlore.dev>
References: <143074@nixpkgs.nixlore.dev> <143074.patch.6bc1c211491a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143074#discussion_r737757825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/google-cloud-sdk.nix b/nixos/tests/google-cloud-sdk.nix
> @@ -0,0 +1,13 @@
> [...]
> +
> +  machine = { pkgs, ... }: {
> +    environment.systemPackages = [ pkgs.google-cloud-sdk ];
> +  };
> +
> +  testScript = ''
> +    import json
> +    assert "${pkgs.google-cloud-sdk.version}" in json.loads(machine.succeed("gcloud version --format json"))["Google Cloud SDK"]

We don't need to start a whole vm to run a simple command. Please move that to checkPhase or similar.
