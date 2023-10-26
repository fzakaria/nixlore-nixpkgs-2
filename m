From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Thu, 26 Oct 2023 18:54:38 +0000
Message-ID: <257525.rc1373666117@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1373666117
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -616,6 +623,10 @@ in
>                fi
>                poolImported "${pool}" || poolImport "${pool}"  # Try one last time, e.g. to import a degraded pool.
>              fi
> +
> +            ${optionalString (elem pool (map (e: elemAt (splitString "/" e) 0) clevisDatasets))

similarly, this `optionalString` seems redundant, because when the condition is false, the string would have been an empty string anyway.
