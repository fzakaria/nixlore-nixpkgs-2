From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix Darwin build
Date: Sat, 06 Jun 2020 20:37:36 +0000
Message-ID: <89674.rc436298920@nixpkgs.nixlore.dev>
In-Reply-To: <89674.rc436298893@nixpkgs.nixlore.dev>
References: <89674@nixpkgs.nixlore.dev> <89674.rc436298893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89674#discussion_r436298920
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

It is great that you commented on the patches.

And it is also good to keep packages without manual regex patches.

As it frequently happens, the are some flags that upstream forgot to put in `./configure --help`, but they are in `make/configure.py`:
```python3
    ## add Xcode options
    if (build_tuple.match('*-*-darwin*') and cross is None):
        grp = cli.add_argument_group( 'Xcode Options (macOS only)' )
        grp.add_argument( '--disable-xcode', default=False, action='store_true',
            help='disable Xcode' )
```

If the ` "--force --disable-xcode"` does not work - then we should remove it and have a patch and also open an upstream report, since [there is none at the moment](https://github.com/HandBrake/HandBrake/search?q=xcode+macos&unscoped_q=xcode+macos&type=Issues).
