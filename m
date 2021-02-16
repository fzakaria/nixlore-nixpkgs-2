From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] go: default to 1.16, use binary bootstrap for all platforms
Date: Tue, 16 Feb 2021 21:34:58 +0000
Message-ID: <113230.c780132033@nixpkgs.nixlore.dev>
In-Reply-To: <113230@nixpkgs.nixlore.dev>
References: <113230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113230#issuecomment-780132033
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq is that what you're seeing?

```
$ GOROOT="$GOROOT_BOOTSTRAP" GOOS="" GOARCH="" GO111MODULE=off /nix/store/fbsbnj3ciy8mm3xrp7dxrqfhmslywaaw-go-bootstrap/share/go/bin/go version
Killed: 9

$ codesign -v /nix/store/fbsbnj3ciy8mm3xrp7dxrqfhmslywaaw-go-bootstrap/share/go/bin/go
/nix/store/fbsbnj3ciy8mm3xrp7dxrqfhmslywaaw-go-bootstrap/share/go/bin/go: invalid signature (code or signature have been modified)
In architecture: x86_64
```

The signature inside of the archive is valid.
