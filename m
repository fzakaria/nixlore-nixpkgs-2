From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glow: install shell completions
Date: Mon, 25 Sep 2023 16:01:57 +0000
Message-ID: <257282.rc1336099050@nixpkgs.nixlore.dev>
In-Reply-To: <257282.patch.ea01d14608f9@nixpkgs.nixlore.dev>
References: <257282@nixpkgs.nixlore.dev> <257282.patch.ea01d14608f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257282#discussion_r1336099050
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/glow/default.nix b/pkgs/applications/editors/glow/default.nix
> @@ -19,6 +20,14 @@ buildGoModule rec {
>  
>    ldflags = [ "-s" "-w" "-X=main.Version=${version}" ];
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
