From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] visidata: fix #202165, add shell completions
Date: Thu, 30 Mar 2023 12:24:51 +0000
Message-ID: <223894.rc1153180000@nixpkgs.nixlore.dev>
In-Reply-To: <223894.rc1153101125@nixpkgs.nixlore.dev>
References: <223894@nixpkgs.nixlore.dev> <223894.rc1153101125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223894#discussion_r1153180000
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
> @@ -130,6 +130,10 @@ buildPythonApplication rec {
>      bash dev/test.sh
>      runHook postCheck
>    '';
> +  postInstall = ''
> +    python dev/zsh-completion.py
> +    install -Dm644 _${pname} -t $out/share/zsh/site-functions

Yes <https://github.com/saulpw/visidata/commit/6ffda2adda730702e0bfe9f4fcb2d375e8d920e1>
