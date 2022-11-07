From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Mon, 07 Nov 2022 18:45:26 +0000
Message-ID: <172736.c1306036838@nixpkgs.nixlore.dev>
In-Reply-To: <172736@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#issuecomment-1306036838
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried using Nix inside the built image, but it wasn't possible without the slight modification in the commit I just added, which makes `/nix/store`, `/nix/var/nix` owned by the user running the image. With the new commits you can run Nix like a single-user installation.

I also created an `/etc/nix` with write access to the user, so that a `nix.conf` can be created in `shellHook`. Here's a demo:

```nix
# image.nix
with import ./. {};
dockerTools.streamNixShellImage {
  drv = mkShell {
    buildInputs = [
      nix
      cacert
    ];

    shellHook = ''
      echo "experimental-features = flakes nix-command" > /etc/nix/nix.conf
    '';
  };
}
```

```
$ result=$($(nix-build image.nix) | docker load | cut -b15-) && docker run --rm -it "$result"

[nix-shell:~]$ nix build nixpkgs#hello

[nix-shell:~]$ result/bin/hello
Hello, world!
```

@alexvorobiev Can you test this out for your use case?
