From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fusuma: 1.3.0 -> 2.4.1, fusumaPlugins init
Date: Sun, 11 Sep 2022 15:09:51 +0000
Message-ID: <190783.rc967844046@nixpkgs.nixlore.dev>
In-Reply-To: <190783.patch.758f1ec30dee@nixpkgs.nixlore.dev>
References: <190783@nixpkgs.nixlore.dev> <190783.patch.758f1ec30dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190783#discussion_r967844046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fusuma/plugins.nix b/pkgs/tools/inputmethods/fusuma/plugins.nix
> @@ -0,0 +1,103 @@
> [...]
> +    gemdir = ./fusuma-plugin-sendkey;
> +    exes = [ "fusuma-sendkey" ];
> +
> +    nativeBuildInputs = [ makeWrapper ];
> +
> +    postBuild = ''
> +    wrapProgram "$out/bin/fusuma-sendkey" \
> +      --prefix PATH : ${lib.makeBinPath [ libinput fusuma ]}

```suggestion
      wrapProgram "$out/bin/fusuma-sendkey" \
        --prefix PATH : ${lib.makeBinPath [ libinput fusuma ]}
```
