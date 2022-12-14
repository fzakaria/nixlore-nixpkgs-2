From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.fuzzback: init at unstable-2022-11-21
Date: Wed, 14 Dec 2022 20:54:10 +0000
Message-ID: <204779.rc1048962620@nixpkgs.nixlore.dev>
In-Reply-To: <204779.patch.3bd200b2aa21@nixpkgs.nixlore.dev>
References: <204779@nixpkgs.nixlore.dev> <204779.patch.3bd200b2aa21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204779#discussion_r1048962620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -257,6 +257,34 @@ in rec {
> [...]
> +    nativeBuildInputs = [ pkgs.makeWrapper ];
> +    postInstall = ''
> +      for f in fuzzback.sh preview.sh supported.sh; do
> +        chmod +x $target/scripts/$f
> +        wrapProgram $target/scripts/$f \
> +          --prefix PATH : ${with pkgs; lib.makeBinPath (
> +            [ coreutils fzf gawk gnused ]
> +          )}

```suggestion
          --prefix PATH : ${with pkgs; lib.makeBinPath [ coreutils fzf gawk gnused ]}
```
