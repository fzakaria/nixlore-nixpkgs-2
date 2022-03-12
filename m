From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for Apple M1
Date: Sat, 12 Mar 2022 16:01:21 +0000
Message-ID: <160115.rc825318536@nixpkgs.nixlore.dev>
In-Reply-To: <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
References: <160115@nixpkgs.nixlore.dev> <160115.patch.5497a9278617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160115#discussion_r825318536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -75,18 +85,17 @@ let
> [...]
>            and tool integrations specific for the Go language
>          '';
>          maintainers = [ maintainers.miltador ];
> -        platforms = platforms.linux;
>        };
>      }).overrideAttrs (attrs: {
> -      postFixup = (attrs.postFixup or "") + ''
> +      postFixup = (attrs.postFixup or "") + (lib.optionalString stdenv.isLinux ''

```suggestion
      postFixup = (attrs.postFixup or "") + lib.optionalString stdenv.isLinux ''
```
