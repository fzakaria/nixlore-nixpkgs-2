From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sun, 15 Oct 2023 16:58:37 +0000
Message-ID: <257525.rc1359912487@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1342941162@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1342941162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1359912487
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -148,6 +151,9 @@ let
>            poolImported "${pool}" || poolImport "${pool}"  # Try one last time, e.g. to import a degraded pool.
>          fi
>          if poolImported "${pool}"; then
> +          ${optionalString (elem pool (map (e: elemAt (splitString "/" e) 0) clevisDatasets))
> +              (foldl' (acc: elem: acc + "clevis decrypt < /etc/clevis/${elem}.jwe | zfs load-key ${elem} \n") "" (filter (p: (elemAt (splitString "/" p) 0) == pool) clevisDatasets))}

Thanks :)
