From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sat, 18 Nov 2023 18:28:40 +0000
Message-ID: <257525.rc1398252689@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1398245845@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1398245845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1398252689
X-GitHub-Login: ElvishJerricco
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

Hm, actually, now that I think about it, what if only *some* encrypted datasets are decrypted with clevis? I mean I know that'd be weird, and maybe we can just ignore this usecase as a "why would you do that" kind of thing. In which case, `|| exit 0` seems like a fine solution.
