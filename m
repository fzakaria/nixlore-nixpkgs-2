From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip missing modules.
Date: Thu, 08 Apr 2021 18:15:33 +0000
Message-ID: <114051.c816035200@nixpkgs.nixlore.dev>
In-Reply-To: <114051@nixpkgs.nixlore.dev>
References: <114051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114051#issuecomment-816035200
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ddelabru I just ran into the pyqt5-sip issue, and I've discovered a workaround - if you bring `pyqt5` into a `nix-shell` then for some reason it works (for me, at least):

```
nix-shell -p python3Packages.pyqt5
nix run nixpkgs.hplipWithPlugin -c hp-setup
```

Maybe this suggests that maybe the dependency is accessible only at build time somehow.
