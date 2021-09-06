From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librsvg: fix cross
Date: Mon, 06 Sep 2021 08:07:36 +0000
Message-ID: <136231.rc702692541@nixpkgs.nixlore.dev>
In-Reply-To: <136231.rc698801522@nixpkgs.nixlore.dev>
References: <136231@nixpkgs.nixlore.dev> <136231.rc698801522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136231#discussion_r702692541
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
> @@ -47,6 +55,9 @@ stdenv.mkDerivation rec {
>      bzip2
>      pango
>      libintl
> +    vala

I think instead of doing this, you should add

```
depsBuildBuild = [
  pkg-config
];
```

Same for gobject-introspection.
