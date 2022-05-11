From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinystatus: init at unstable-2021-07-09
Date: Wed, 11 May 2022 08:37:19 +0000
Message-ID: <172373.rc870026851@nixpkgs.nixlore.dev>
In-Reply-To: <172373.patch.294742618e53@nixpkgs.nixlore.dev>
References: <172373@nixpkgs.nixlore.dev> <172373.patch.294742618e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172373#discussion_r870026851
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tinystatus/default.nix b/pkgs/tools/networking/tinystatus/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    runHook preInstall
> +    install -Dm755 tinystatus $out/bin/tinystatus
> +    wrapProgram $out/bin/tinystatus \
> +      --set PATH "${lib.makeBinPath [stdenvNoCC curl netcat unixtools.ping coreutils mktemp findutils gnugrep]}"
> +    runHook postInstall
> +  '';
> +  meta = with lib; {
> +    description = "A static HTML status page generator written in pure shell.";

```suggestion
    description = "A static HTML status page generator written in pure shell";
```

contributing requires trailing no periods

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md?plain=1#L40-L43
