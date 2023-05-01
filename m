From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: restrict pkgsi686Linux to x86_64-linux
Date: Mon, 01 May 2023 18:18:42 +0000
Message-ID: <229276.rc1181776252@nixpkgs.nixlore.dev>
In-Reply-To: <229276.patch.d63a432b0e30@nixpkgs.nixlore.dev>
References: <229276@nixpkgs.nixlore.dev> <229276.patch.d63a432b0e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229276#discussion_r1181776252
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/default.nix
> @@ -100,6 +100,7 @@ let
>      exec ${run} "$@"
>    '';
>  
> +  indentLines = str: concatMapStrings (s: s + "\n") (map (s: "  " + s) (filter (s: s != "") (lib.splitString "\n" str)));

```suggestion
  indentLines = str: lib.concatMapStrings (s: s + "\n") (map (s: "  " + s) (filter (s: s != "") (lib.splitString "\n" str)));
```
