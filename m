From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: Fix compilation on aarch64-darwin
Date: Thu, 16 Sep 2021 18:12:12 +0000
Message-ID: <137512.rc710361377@nixpkgs.nixlore.dev>
In-Reply-To: <137512.patch.981685745887@nixpkgs.nixlore.dev>
References: <137512@nixpkgs.nixlore.dev> <137512.patch.981685745887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137512#discussion_r710361377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -45,6 +46,8 @@ buildPythonApplication rec {
>      libpng
>      python3
>      zlib
> +  ] ++ lib.optionals (UserNotifications != null) [

```suggestion
  ] ++ lib.optionals stdenv.isDarwin [
```
