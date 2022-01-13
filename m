From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bison: Test failures while building with qemu-binfmt (e.g. armv7l-linux)
Date: Thu, 13 Jan 2022 04:39:03 +0000
Message-ID: <154308.c1011790525@nixpkgs.nixlore.dev>
In-Reply-To: <154308@nixpkgs.nixlore.dev>
References: <154308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154308#issuecomment-1011790525
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the "right" way would be but we can monkey-patch it. binfmt does have an option to preserve argv0 but we have to pass it to qemu in the right way. Debian just enabled all the flags and it works somehow. They don't have any wrapper script but maybe they set special options when compiling qemu, e.g. [`CONFIG_FORCE_PRESERVE_ARGV0`](https://patchew.org/QEMU/20191024153847.31815-1-laurent@vivier.eu/).

This is what works for NixOS:
1. enable `boot.binfmt.registrations.armv7l-linux.preserveArgvZero = true;`
2. patch the binfmt script to pass the second parameter after `-0`

Here is the modified `/run/binfmt/armv7l-linux`:
```
#!/nix/store/v1d8l3zqnia3hccqd0701szhlx22g54z-bash-5.1-p8/bin/sh
argv0="$2"; prog="$1"; shift; shift
exec -- /nix/store/v8r3mxj08v1i62a5mkjashyh4hflmlhi-qemu-6.1.0/bin/qemu-arm -0 "$argv0" "$prog" "$@"
# instead of: exec -- /nix/store/v8r3mxj08v1i62a5mkjashyh4hflmlhi-qemu-6.1.0/bin/qemu-arm "$@"
```

We can *almost* change this with `mkForce` but `boot.binfmt.registrations.armv7l-linux.interpreter` has to be a path.

In any case, this is a qemu / binfmt issue so I guess we should open a new issue. The test in bison is a bit unclean in my opinion but it will be fine in normal environments.
