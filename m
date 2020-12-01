From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 2.1.0 -> 2.2.0
Date: Tue, 01 Dec 2020 11:39:41 +0000
Message-ID: <105558.rc533344213@nixpkgs.nixlore.dev>
In-Reply-To: <105558.patch.074dd0a59e3e@nixpkgs.nixlore.dev>
References: <105558@nixpkgs.nixlore.dev> <105558.patch.074dd0a59e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105558#discussion_r533344213
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman.nix b/nixos/tests/podman.nix
> @@ -61,6 +61,12 @@ import ./make-test-python.nix (
>            podman.succeed("podman stop sleeping")
>            podman.succeed("podman rm sleeping")
>  
> +
> +      podman.succeed(
> +          "mkdir -p /tmp/podman-run-1000/libpod && chown alice -R /tmp/podman-run-1000"
> +      )

Thank you @adisbladis! :pray: I'm wondering if this is a Podman regression and there is a missing `mkdirAll` somewhere in the code base.
