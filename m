From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 22:17:14 +0000
Message-ID: <258301.rc1343216905@nixpkgs.nixlore.dev>
In-Reply-To: <258301.rc1342891231@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev> <258301.rc1342891231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#discussion_r1343216905
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  # dosbox-x really wants to use its own SDL_NET
> +  # https://github.com/joncampbell123/dosbox-x/blob/5eea489cda7c1e6fbd1ded6932dd8459b5e0693a/build-sdl2#L42
> +  preConfigure = ''
> +    ./autogen.sh
> +    pushd vs/sdlnet
> +    ./build-dosbox.sh
> +    popd
> +  '';

I think the autoreconfhook stage has resolved this issue but I'm not sure if you were getting at something meatier with the static options. Leaving open for now and you can resolve if all's well.
