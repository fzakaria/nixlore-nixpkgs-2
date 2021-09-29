From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pamixer: 1.4 -> unstable-2021-03-29
Date: Wed, 29 Sep 2021 22:10:58 +0000
Message-ID: <139961.rc718920084@nixpkgs.nixlore.dev>
In-Reply-To: <139961.patch.4c2579ed946e@nixpkgs.nixlore.dev>
References: <139961@nixpkgs.nixlore.dev> <139961.patch.4c2579ed946e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139961#discussion_r718920084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pamixer/default.nix b/pkgs/applications/audio/pamixer/default.nix
> @@ -1,20 +1,31 @@
> [...]
>      install -Dm755 pamixer -t $out/bin
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    gzip -c pamixer.1 > pamixer.1.gz
> +    installManPage pamixer.1.gz

```suggestion
    installManPage pamixer.1
```
Dont automatically.
