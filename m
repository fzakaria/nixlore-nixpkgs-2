From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kiwix-tools: init at 3.4.0
Date: Fri, 13 Jan 2023 05:39:21 +0000
Message-ID: <206254.rc1068950887@nixpkgs.nixlore.dev>
In-Reply-To: <206254.rc1065139353@nixpkgs.nixlore.dev>
References: <206254@nixpkgs.nixlore.dev> <206254.rc1065139353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206254#discussion_r1068950887
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kiwix/lib.nix b/pkgs/applications/misc/kiwix/lib.nix
> @@ -51,4 +51,12 @@ stdenv.mkDerivation rec {
> [...]
>    '';
> +
> +  meta = with lib; {
> +    description = "Common code base for all Kiwix ports";
> +    homepage = "https://kiwix.org";
> +    license = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ajs124 colinsane ];

to be clear: you're listed in tree as the maintainer for the `kiwix` package in <pkgs/applications/misc/kiwix/default.nix>, and <pkgs/applications/misc/kiwix/lib.nix> is (was) sort of just an internal detail of that package.

i've updated this PR so that i'll take exclusive maintainership of the `lib.nix` file though, and i'll make sure the diff doesn't add your name to any lines it wasn't on before. **if** you're wanting to not be maintainer of the `kiwix` package either though, probably makes sense to open another PR just for that so that it's not tied up by this one.
