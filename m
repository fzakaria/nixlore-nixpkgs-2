From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcumgr: init at unstable-2022-10-04
Date: Thu, 27 Jul 2023 00:32:16 +0000
Message-ID: <244930.rc1275607215@nixpkgs.nixlore.dev>
In-Reply-To: <244930.rc1273375801@nixpkgs.nixlore.dev>
References: <244930@nixpkgs.nixlore.dev> <244930.rc1273375801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244930#discussion_r1275607215
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/mcumgr/default.nix b/pkgs/tools/admin/mcumgr/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    repo = "mynewt-mcumgr-cli";
> +    rev = "5c56bd24066c780aad5836429bfa2ecc4f9a944c";
> +    sha256 = "sha256-WyaDnCRyZRwOkZyzNp1ouhNY5HuAvU6U3yUjiB5m+uE=";
> +  };
> +
> +  vendorSha256 = "sha256-EPwV47zeBqxQPtD9QeQTKB64PmMt4HYseg38cI/owwE=";
> +
> +  patchPhase = ''

They can.
I will enter in a more technical discussion...

Usually the default `patchPhase` patch the source code by applying the files listed in `patches`, between the `prePatch` and `postPatch` hooks.

If you write a custom `patchPhase`, then it will not be possible to apply `patches` (at least not easily).

Then you should use `postPatch` instead of a full custom `patchPhase`.
