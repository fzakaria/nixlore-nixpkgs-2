From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage deletes base image's /bin directory
Date: Sun, 24 Jan 2021 17:12:24 +0000
Message-ID: <110696.c766396426@nixpkgs.nixlore.dev>
In-Reply-To: <110696@nixpkgs.nixlore.dev>
References: <110696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110696#issuecomment-766396426
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that the builder really has the knowledge of the previous layers. If a symlink gets replaced by a folder, it's going to shadow it.

Fedora and friends have unified /bin and /usr/bin so it's probably possible to re-symlink those binaries into /bin using the `runAsRoot` instruction. It would look something like this:

```nix
buildImage {
  # ...
  runAsRoot = ''
    #!{pkgs.stdenv.shell}
    set -euo pipefail
    for file in usr/bin/* ; do
      ln -s "/$file" "bin/$(basename "$file")"
    done
  '';
}
```
