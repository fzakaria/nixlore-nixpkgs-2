From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: apply @tildearrow's low latency patch
Date: Fri, 27 Nov 2020 09:09:29 +0000
Message-ID: <101041.rc531469256@nixpkgs.nixlore.dev>
In-Reply-To: <101041.patch.19ae343d6372@nixpkgs.nixlore.dev>
References: <101041@nixpkgs.nixlore.dev> <101041.patch.19ae343d6372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101041#discussion_r531469256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -37,7 +39,13 @@ mkDerivation {
>    patches = [
>      ./0001-follow-symlinks.patch
>      ./0002-xwayland.patch
> -  ];
> +  ]++ lib.optional lowLatencyPatch (fetchpatch {

```suggestion
  ] ++ lib.optional lowLatencyPatch (fetchpatch {
```
