From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Sat, 07 Jan 2023 23:23:46 +0000
Message-ID: <208964.rc1064058539@nixpkgs.nixlore.dev>
In-Reply-To: <208964.rc1064046629@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev> <208964.rc1064046629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#discussion_r1064058539
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kaufkauflist/default.nix b/pkgs/applications/misc/kaufkauflist/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +    mkdir -p $out
> +    cp -vr build/* $out/
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

"like before"? I didn't go through all of the past revisions of this PR, is that what you mean? (If so, why did you remove it?)

And the structure really doesn't matter, we (sadly) don't have much convention. Though I would say it's a good idea to put at least the web files in `$out/share/kaufkauflist`, not sure where the best place for the schema would be though, since I doubt you want that being served.
