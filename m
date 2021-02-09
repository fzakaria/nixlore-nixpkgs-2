From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: $SOURCE_DATE_EPOCH is always 1 if `src=` points to a local directory
Date: Tue, 09 Feb 2021 23:15:21 +0000
Message-ID: <112595.c776308696@nixpkgs.nixlore.dev>
In-Reply-To: <112595@nixpkgs.nixlore.dev>
References: <112595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112595#issuecomment-776308696
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  tarballDir = dir: builtins.storePath (builtins.exec ["/bin/sh" "-c" ''
    set -e
    >&2 tar -C ${lib.escapeShellArg (builtins.dirOf dir)} -cvf /tmp/result.tar ${lib.escapeShellArg (builtins.baseNameOf dir)}
    >&2 echo -n "{ memo = \"$(nix add-to-store /tmp/result.tar)\"; }"
    echo -n "{ memo = \"$(nix add-to-store /tmp/result.tar)\"; }"
    rm /tmp/result.tar
  '']).memo;
```
and then
```
   src = tarballDir "/dev/directory";
```
does the trick, although it is not nice
