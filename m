From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soldat-unstable: init at unstable-2020-11-26; gamenetworkingsockets: init at 1.2.0
Date: Tue, 05 Jan 2021 15:31:19 +0000
Message-ID: <108436.rc552005720@nixpkgs.nixlore.dev>
In-Reply-To: <108436.rc551944314@nixpkgs.nixlore.dev>
References: <108436@nixpkgs.nixlore.dev> <108436.rc551944314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108436#discussion_r552005720
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/soldat-unstable/default.nix b/pkgs/games/soldat-unstable/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +      wrapProgram "$p" \
> +        --run "mkdir -p \"$configDir\"" \
> +        --add-flags "-fs_portable 0" \
> +        --add-flags "-fs_userpath \"$configDir\"" \
> +        --add-flags "-fs_basepath \"${base}/share/soldat\""
> +    done
> +  '';

soldat and soldatserver expect to be run from the `client` or `server` subdirectories of the development repository respectively. By default they assume `fs_basepath` and `fs_userpath` are the same directory as their executable which obviously doesn't work since that would be in `/nix/store`.

I contemplated using `./` as a default for `fs_userpath`, but it's also not a nice solution and relatively annoying.

Upstreaming `XDG_CONFIG_HOME` could be an idea, unfortunately haven't heard a lot on the other patch yet as well. I guess I'll try make a patch which uses `XDG_CONFIG_HOME` on Unix and `%AppData%` on Windows…
