From: "elsbrock" <elsbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Sun, 15 Oct 2023 19:13:35 +0000
Message-ID: <259275.c1763478985@nixpkgs.nixlore.dev>
In-Reply-To: <259275@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#issuecomment-1763478985
X-GitHub-Login: elsbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried it like this:

```nix
  services.caddy = {
    enable = true;
    package = (pkgs.callPackage ./custom-caddy.nix {
      externalPlugins = [
        {name = "caddy-security"; repo = "github.com/greenpau/caddy-security"; version = "v1.1.20"; }
      ];
      vendorHash = "sha256-YNcQtjPGQ0XMSog+sWlH4lG/QdbdI0Lyh/fUGqQUFaY=";
    });
  };
```

I am getting

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/6qhv0b3ripxgjyw8jhibqmn1i3r91bzs-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
@nix { "action": "setPhase", "phase": "buildPhase" }
building
Building subPackage ./cmd/caddy
go: finding module for package github.com/greenpau/caddy-security
cmd/caddy/main.go:36:1: cannot query module due to -mod=vendor
```

**Edit**: nevermind, got it working by resetting the vendorHash to something else. Cool, works for me and solves the issue.
