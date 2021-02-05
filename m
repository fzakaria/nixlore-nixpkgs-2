From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nb: init at 5.7.8
Date: Fri, 05 Feb 2021 14:02:52 +0000
Message-ID: <110962.rc570987902@nixpkgs.nixlore.dev>
In-Reply-To: <110962.patch.6a444722f916@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev> <110962.patch.6a444722f916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962#discussion_r570987902
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nb/default.nix b/pkgs/applications/misc/nb/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +    mv nb $out/bin/
> +    mv bin/bookmark $out/bin/

```suggestion
    install -Dm755 nb bin/bookmark -t $out/bin
```
