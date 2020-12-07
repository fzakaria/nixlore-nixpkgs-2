From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s3ql: 3.3.2 -> 3.6.0
Date: Mon, 07 Dec 2020 21:36:12 +0000
Message-ID: <106283.rc537850336@nixpkgs.nixlore.dev>
In-Reply-To: <106283.patch.e405f809ee6b@nixpkgs.nixlore.dev>
References: <106283@nixpkgs.nixlore.dev> <106283.patch.e405f809ee6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106283#discussion_r537850336
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/s3ql/default.nix b/pkgs/tools/backup/s3ql/default.nix
> @@ -1,32 +1,49 @@
> [...]
> -  checkPhase = ''
> -    # Removing integration tests
> -    rm tests/t{4,5,6}_*
> -    pytest tests
> +  postInstall = ''
> +    wrapProgram $out/bin/umount.s3ql \
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ psmisc ]}
>    '';

I would prefer the source could be patched to call the related utility, as this will allow it to work even when imported as a module or when using `python -m`
