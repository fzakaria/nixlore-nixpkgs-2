From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sat, 18 Nov 2023 21:12:37 +0000
Message-ID: <257525.rc1398272719@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1398245845@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1398245845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1398272719
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -153,6 +156,10 @@ let
>            poolImported "${pool}" || poolImport "${pool}"  # Try one last time, e.g. to import a degraded pool.
>          fi
>          if poolImported "${pool}"; then
> +        ${let cmd = concatMapStringsSep "\n" (elem: "clevis decrypt < /etc/clevis/${elem}.jwe | zfs load-key ${elem}") (filter (p: (elemAt (splitString "/" p) 0) == pool) clevisDatasets); in
> +            optionalString (cmd != "") (cmd + " || ")}

But I've done the change, each clevis decryption has its own independent bash line that can not have non zero return code.
