From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drawterm: 2023-03-05 -> 2023-06-27, drawterm-wayland, and audio fixes
Date: Fri, 30 Jun 2023 15:08:32 +0000
Message-ID: <240170.rc1247977762@nixpkgs.nixlore.dev>
In-Reply-To: <240170.patch.d1f2d75d20bb@nixpkgs.nixlore.dev>
References: <240170@nixpkgs.nixlore.dev> <240170.patch.d1f2d75d20bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240170#discussion_r1247977762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/drawterm/default.nix b/pkgs/tools/admin/drawterm/default.nix
> @@ -1,37 +1,93 @@
> [...]
> +      (regex "/Xcode.app/Contents/Developer/usr/bin/ibtool")
> +      (regex "/Xcode.app/Contents/Developer/usr/bin/xcodebuild"))
> +    (allow file-read*)
> +    (deny file-read* (subpath "/usr/local") (with no-log))
> +    (allow file-write* (subpath "/private/var/folders"))
> +  '';
> +
> +  makeFlags = [ "CONF=${plat}" ] ++ (if plat == "osx-cocoa" then [ "CC=clang" ] else []);

```suggestion
  makeFlags = [ "CONF=${plat}" ]
   ++ lib.optional (plat == "osx-cocoa") "CC=clang";
```
