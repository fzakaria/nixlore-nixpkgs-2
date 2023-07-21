From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nanoemoji: init at 0.15.1
Date: Fri, 21 Jul 2023 12:56:00 +0000
Message-ID: <243967.rc1270646088@nixpkgs.nixlore.dev>
In-Reply-To: <243967.patch.0e1c1dad5fb4@nixpkgs.nixlore.dev>
References: <243967@nixpkgs.nixlore.dev> <243967.patch.0e1c1dad5fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243967#discussion_r1270646088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nanoemoji/default.nix b/pkgs/tools/misc/nanoemoji/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +  makeWrapperArgs = [
> +    "--prefix PATH : ${lib.makeBinPath [ pngquant resvg ]}"
> +  ];
> +
> +  preCheck = ''
> +    # make sure the built binaries (nanoemoji/maximum_color) can be found by the test
> +    export PATH="$out/bin:''${PATH}"

```suggestion
    export PATH="$out/bin:$PATH"
```
we can avoid the quoting hell like this
