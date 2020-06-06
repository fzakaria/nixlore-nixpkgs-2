From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix Darwin build
Date: Sat, 06 Jun 2020 20:37:00 +0000
Message-ID: <89674.rc436298893@nixpkgs.nixlore.dev>
In-Reply-To: <89674.patch.bf0c0323ea64@nixpkgs.nixlore.dev>
References: <89674@nixpkgs.nixlore.dev> <89674.patch.bf0c0323ea64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89674#discussion_r436298893
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -84,6 +92,11 @@ _EOF
>      sed -e 's/^[[:space:]]*\(meson\|ninja\|nasm\)[[:space:]]*= ToolProbe.*$//g' \
>          -e '/    ## Additional library and tool checks/,/    ## MinGW specific library and tool checks/d' \
>          -i make/configure.py
> +
> +    # Prevent the configure script from failing on Darwin if xcodebuild isn't
> +    # available, which it isn't in the Nix context. (The actual build goes fine
> +    # without xcodebuild.)
> +    sed -e '/xcodebuild = ToolProbe/s/abort=.\+)/abort=False)/' -i make/configure.py

Interesting.

I previously talked to upstream developers about that `xcode` check, I even opened a report for it, they said that that check is optional.
Well, it is at least good to disable the check if it is not needed.

Does the present in file:
```
if stdenv.isDarwin then "--disable-xcode" else ""
```

works, or manual patching is indeed needed?

We can add `--force` into it if we really want.
