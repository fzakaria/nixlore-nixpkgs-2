From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: add optional dbus dependency
Date: Fri, 15 Jul 2022 15:53:22 +0000
Message-ID: <181587.rc922299008@nixpkgs.nixlore.dev>
In-Reply-To: <181587.patch.9f80c7486b81@nixpkgs.nixlore.dev>
References: <181587@nixpkgs.nixlore.dev> <181587.patch.9f80c7486b81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181587#discussion_r922299008
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/jellyfin-media-player/default.nix b/pkgs/applications/video/jellyfin-media-player/default.nix
> @@ -74,6 +75,8 @@ mkDerivation rec {
>      "-DCMAKE_BUILD_TYPE=Release"
>      "-DQTROOT=${qtbase}"
>      "-GNinja"
> +  ] ++ lib.optional (!withDbus) [

```suggestion
  ] ++ lib.optionals (!withDbus) [
```

This creates a nested list.

```console
nix-repl> [ "moo" ] ++ lib.optional true [ "oink" ]
[ "moo" [ ... ] ]
```

I think you want `lib.optionals` instead.

```console
nix-repl> [ "moo" ] ++ lib.optionals true [ "oink" ]
[ "moo" "oink" ]
```
