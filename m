From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jquake: discard debug messages by default
Date: Thu, 24 Jun 2021 18:45:13 +0000
Message-ID: <128030.rc658198138@nixpkgs.nixlore.dev>
In-Reply-To: <128030.patch.bbea3741fc6a@nixpkgs.nixlore.dev>
References: <128030@nixpkgs.nixlore.dev> <128030.patch.bbea3741fc6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128030#discussion_r658198138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jquake/default.nix b/pkgs/applications/misc/jquake/default.nix
> @@ -13,11 +15,14 @@ stdenv.mkDerivation rec {
>  
>    sourceRoot = ".";
>  
> +  # JQuake emits a lot of debug-like messages on stdout. Either drop the output
> +  # stream entirely or log them at 'user.debug' level.
> +  logDestination = if logOutput then ''| logger -p user.debug''
> +                   else ''> \/dev\/null'';

```suggestion
```
