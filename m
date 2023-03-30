From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] visidata: fix #202165, add shell completions
Date: Thu, 30 Mar 2023 11:11:15 +0000
Message-ID: <223894.rc1153101125@nixpkgs.nixlore.dev>
In-Reply-To: <223894.patch.33038e45421e@nixpkgs.nixlore.dev>
References: <223894@nixpkgs.nixlore.dev> <223894.patch.33038e45421e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223894#discussion_r1153101125
X-GitHub-Login: superherointj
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

No bash completion?
