From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman rootless startup: missing dependency in systemd PATH
Date: Tue, 27 Jun 2023 16:23:32 +0000
Message-ID: <138423.c1609849179@nixpkgs.nixlore.dev>
In-Reply-To: <138423@nixpkgs.nixlore.dev>
References: <138423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138423#issuecomment-1609849179
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Podman cannot be used with the package only, configuration around it is required:
https://search.nixos.org/options?channel=23.05&show=virtualisation.podman.enable

This issue is for NixOS I believe. On Debian, you would need to write a module yourself or use a Debian package (`.deb`) instead.

From the module, you would need to install it this way:

```nix
(pkgs.podman.override {
  extraPackages = [
    # setuid shadow
    "/run/wrappers"
  ]
})
```

Not sure what is the minimum config to get it running and if `/run/wrappers` is what it is called in Debian, but that's the solution to this issue.
