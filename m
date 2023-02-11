From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste: init at 0.4.6
Date: Sat, 11 Feb 2023 00:59:34 +0000
Message-ID: <215626.rc1103458512@nixpkgs.nixlore.dev>
In-Reply-To: <215626.rc1103417165@nixpkgs.nixlore.dev>
References: <215626@nixpkgs.nixlore.dev> <215626.rc1103417165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215626#discussion_r1103458512
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/celeste/default.nix b/pkgs/applications/networking/sync/celeste/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    pushd $cargoDepsCopy/librclone
> +    oldHash=$(sha256sum src/lib.rs | cut -d " " -f 1)
> +    patch -p1 < ${librclone-mismatched-types-patch}
> +    substituteInPlace .cargo-checksum.json \
> +      --replace $oldHash $(sha256sum src/lib.rs | cut -d " " -f 1)
> +    popd
> +  '';
> +

~~Wow, that's cursed.~~ I'd recommend adding a comment explaining why, and showing that [this is what upstream does to build it, too](https://github.com/hwittenborn/celeste/blob/765dfa25c5ce5a52bcaf347e94c8e8de5f27972b/justfile#L1-L3).
