From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.6.0 -> 3.8.0
Date: Sun, 24 Jan 2021 02:24:16 +0000
Message-ID: <110652.rc563226094@nixpkgs.nixlore.dev>
In-Reply-To: <110652.patch.c841fa4908cb@nixpkgs.nixlore.dev>
References: <110652@nixpkgs.nixlore.dev> <110652.patch.c841fa4908cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110652#discussion_r563226094
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -166,11 +176,24 @@ in stdenv.mkDerivation rec {
> [...]
> -    # will not be able to find /usr/bin/env, as it does not exists in sandbox
> +    # will not be able to find /usr/bin/env, as it does not exist in sandbox
>      patchShebangs .
>  
> -    # rebuild binaries, we use npm here, as yarn does not provider alternative
> -    # that would not atempt to try to reinstall everything and break out
> +    '' + stdenv.lib.strings.optionalString stdenv.isDarwin ''
> +

```suggestion
    '' + lib.optionalString stdenv.isDarwin ''
```

not sure if optionalString or optionalStrings
