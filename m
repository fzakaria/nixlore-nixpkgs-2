From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: fix mishandling of empty package list
Date: Thu, 21 Apr 2022 19:00:33 +0000
Message-ID: <169316.c1105643481@nixpkgs.nixlore.dev>
In-Reply-To: <169316@nixpkgs.nixlore.dev>
References: <169316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169316#issuecomment-1105643481
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken `Emacs.app` for macOS. It attempts to open a file named `@autoloadExpression@` when launched.
```bash
❯  cat /nix/store/s4qap3d59vcik80i6cgbk1spi656i05i-emacs-with-packages-28.1/Applications/Emacs.app/Contents/MacOS/Emacs
#!/nix/store/vgjv7263732i5s34g40iwlw0avwp2s6j-bash-5.1-p16/bin/bash

IFS=:

newLoadPath=()
newNativeLoadPath=()
added=

if [[ -n $EMACSLOADPATH ]]
then
    while read -rd: entry
    do
        if [[ -z $entry && -z $added ]]
        then
            newLoadPath+=(/nix/store/a2qgj9jzr46w2icc5cz5zl8l1mqx4dcy-emacs-packages-deps/share/emacs/site-lisp)
            added=1
        fi
        newLoadPath+=("$entry")
    done <<< "$EMACSLOADPATH:"
else
    newLoadPath+=(/nix/store/a2qgj9jzr46w2icc5cz5zl8l1mqx4dcy-emacs-packages-deps/share/emacs/site-lisp)
    newLoadPath+=("")
fi

if [[ -n $EMACSNATIVELOADPATH ]]
then
    while read -rd: entry
    do
        if [[ -z $entry && -z $added ]]
        then
            newNativeLoadPath+=(@wrapperSiteLispNative@)
            added=1
        fi
        newNativeLoadPath+=("$entry")
    done <<< "$EMACSNATIVELOADPATH:"
else
    newNativeLoadPath+=(@wrapperSiteLispNative@)
    newNativeLoadPath+=("")
fi

export EMACSLOADPATH="${newLoadPath[*]}"
export emacsWithPackages_siteLisp=/nix/store/a2qgj9jzr46w2icc5cz5zl8l1mqx4dcy-emacs-packages-deps/share/emacs/site-lisp

export EMACSNATIVELOADPATH="${newNativeLoadPath[*]}"
export emacsWithPackages_siteLispNative=@wrapperSiteLispNative@

exec /nix/store/4klj5wlj81qcdd80pvafrb2dsx228433-emacs-28.1/Applications/Emacs.app/Contents/MacOS/Emacs @autoloadExpression@ "$@"
```
