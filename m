From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airgeddon: init at 11.01
Date: Sun, 22 May 2022 15:11:07 +0000
Message-ID: <173885.rc878883362@nixpkgs.nixlore.dev>
In-Reply-To: <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
References: <173885@nixpkgs.nixlore.dev> <173885.patch.1e5b8da09de9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173885#discussion_r878883362
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/airgeddon/default.nix b/pkgs/tools/networking/airgeddon/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +      s|\$\{0\}|${placeholder "out"}/bin/airgeddon|
> +      s|tmux send-keys -t "([^"]+)" "|tmux send-keys -t "\1" "export PATH=\\"$PATH\\"; |
> +      ' airgeddon.sh
> +  '';
> +
> +  # ATTENTION: No need to chdir around, we're removing the occurrences of "$(pwd)"
> +  postInstall = ''
> +    wrapProgram $out/bin/airgeddon --prefix PATH : ${makeBinPath deps}

You could just have
```
    wrapProgram $out/bin/airgeddon --prefix PATH : ${lib.makeBinPath deps}
```
and I guess the effect would be the same.
