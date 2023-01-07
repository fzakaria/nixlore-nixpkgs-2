From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Sat, 07 Jan 2023 21:03:42 +0000
Message-ID: <208964.rc1064046882@nixpkgs.nixlore.dev>
In-Reply-To: <208964.patch.e2e55f8075c2@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev> <208964.patch.e2e55f8075c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#discussion_r1064046882
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kaufkauflist/default.nix b/pkgs/applications/misc/kaufkauflist/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    homepage = "https://codeberg.org/annaaurora/kaufkauflist";
> +    description = "A to-do list for shopping or other use cases";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ annaaurora ];
> +    platforms = platforms.all;

This is superfluous, `buildNpmPackage` already sets `meta.platforms` to match Node's.
