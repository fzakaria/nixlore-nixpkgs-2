From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste: init at 0.4.6
Date: Sat, 11 Feb 2023 03:33:05 +0000
Message-ID: <215626.rc1103499573@nixpkgs.nixlore.dev>
In-Reply-To: <215626.patch.b80328454865@nixpkgs.nixlore.dev>
References: <215626@nixpkgs.nixlore.dev> <215626.patch.b80328454865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215626#discussion_r1103499573
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/celeste/default.nix b/pkgs/applications/networking/sync/celeste/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  # Upstream does the same: https://github.com/hwittenborn/celeste/blob/765dfa2/justfile#L1-L3
> +  cargoBuildFlags = [ "--bin" "celeste-tray" ];
> +  postConfigure = ''
> +    cargoBuildHook
> +    cargoBuildFlags=
> +  '';
> +
> +  RUSTC_BOOTSTRAP = 1;

the sorting here looks a little weird, I would personally sort it this way

- nativeBuildInputs
- buildInputs
- postPatch or cargoBuildFlags
- postConfigure
- RUSTC_BOOTSTRAP
