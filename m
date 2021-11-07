From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve makeWrapper's wrapped program naming
Date: Sun, 07 Nov 2021 12:23:58 +0000
Message-ID: <144981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144981
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Wrapped programs have a cryptic `.progname-wrapped` name which some applications like to display as their name in the application window and other places.

It'd be much better if the executable file kept its real name and was moved somewhere else like `$out/bin/wrapped/progname`.

The big problem here is how to handle more than one wrapping (which happens sometimes). A trivial implementation would be to just created nested `/wrapped` subdirs and a quick implementation of that in https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh like
```bash
# Syntax: wrapProgram <PROGRAM> <MAKE-WRAPPER FLAGS...>
wrapProgram() {
    local prog="$1"
    local hidden

    assertExecutable "$prog"

    hidden="$(dirname "$prog")/wrapped/"
    while [ -e "$hidden" ]; do
      hidden="$hidden/wrapped"
    done
    mkdir -p "$hidden"
    mv "$prog" "$hidden"/"$(basename $prog)"
    # Silence warning about unexpanded $0:
    # shellcheck disable=SC2016
    makeWrapper "$hidden"/"$(basename $prog)" "$prog" --argv0 '$0' "${@:2}"
}
```
keeps the app name but unfortunately won't quite work:
* A second wrapping moves the first wrapper instead of the wrapped program
* Moving a wrapper like this would require editing its content because it now has to point one level deeper.

Another idea I've had is to create `.wrapped{,_,__,___,...}` dirs to keep the wrappers in instead of filenames which I'll explore now but that doesn't sound very clean either.

What are your thoughts on how to do this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144981
