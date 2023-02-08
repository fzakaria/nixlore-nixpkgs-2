From: "asininemonkey" <asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: missing 'newuidmap' dependency
Date: Wed, 08 Feb 2023 17:51:44 +0000
Message-ID: <215332.c1423014969@nixpkgs.nixlore.dev>
In-Reply-To: <215332@nixpkgs.nixlore.dev>
References: <215332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215332#issuecomment-1423014969
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies. Just saw the note on `https://nixos.wiki/wiki/podman` about `shadow`. Added the following:

```console
    podman = {
      defaultNetwork.dnsname.enable = true;

      extraPackages = [
        pkgs.shadow
      ];
    };
```

But I now get the following errors and I'm not sure how to proceed:

```console
Feb 08 17:38:15 msi-pro podman[31003]: time="2023-02-08T17:38:15Z" level=info msg="/nix/store/s3knb6phh93gw0m4ivf03gdvcfbz4xsr-podman-4.3.1/bin/podman filtering at log level info"
Feb 08 17:38:15 msi-pro podman[31003]: time="2023-02-08T17:38:15Z" level=error msg="running `/nix/store/x11m9ia6abm3ghj74911xy0vfbz9fwa7-shadow-4.11.1/bin/newuidmap 31037 0 1000 1 1 100000 65536`: newuidmap: write to uid_map failed: Operation not permitted\n"
Feb 08 17:38:15 msi-pro podman[31003]: Error: cannot set up namespace using "/nix/store/x11m9ia6abm3ghj74911xy0vfbz9fwa7-shadow-4.11.1/bin/newuidmap": should have setuid or have filecaps setuid: exit status 1
```
