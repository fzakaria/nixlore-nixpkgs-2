From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borg-sans-mono: init at 0.2.0
Date: Tue, 15 Mar 2022 09:16:57 +0000
Message-ID: <164177.rc826741334@nixpkgs.nixlore.dev>
In-Reply-To: <164177.patch.ae3cb6ac7012@nixpkgs.nixlore.dev>
References: <164177@nixpkgs.nixlore.dev> <164177.patch.ae3cb6ac7012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164177#discussion_r826741334
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/borg-sans-mono/default.nix b/pkgs/data/fonts/borg-sans-mono/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchzip }:
> +
> +let
> +  version = "0.2.0";
> +in
> +fetchzip {
> +  name = "borg-sans-mono-ttf-${version}";

I like to have `pname` and `version` up here a bit like a normal drv and then join them below in name

`name = "${pname}-${version}";`

```suggestion
let
  pname = "borg-sans-mono-ttf";
  version = "0.2.0";
in
fetchzip {
  name = "${pname}-${version}";
```
