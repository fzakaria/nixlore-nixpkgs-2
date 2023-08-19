From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goxlr-utility: init at 0.12.6 (fixes #243701)
Date: Sat, 19 Aug 2023 12:35:34 +0000
Message-ID: <249860.rc1299181492@nixpkgs.nixlore.dev>
In-Reply-To: <249860.patch.a9365b9c098a@nixpkgs.nixlore.dev>
References: <249860@nixpkgs.nixlore.dev> <249860.patch.a9365b9c098a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249860#discussion_r1299181492
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/goxlr-utility/default.nix b/pkgs/tools/audio/goxlr-utility/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    installShellCompletion --zsh  $completions_dir/_goxlr-daemon
> +  '';
> +
> +  meta = with lib; {
> +    description = "An unofficial GoXLR App replacement for Linux, Windows and MacOS";
> +    homepage = "https://github.com/GoXLR-on-Linux/goxlr-utility";
> +    license = licenses.mit;
> +    maintainers = [ errnoh ];

I am pretty sure ofborg won't like it. I think it should be:

```suggestion
    maintainers = with maintainers; [ errnoh ];
```
