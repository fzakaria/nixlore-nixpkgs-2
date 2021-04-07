From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: allow adding an extension
Date: Wed, 07 Apr 2021 10:36:21 +0000
Message-ID: <118662.c814804910@nixpkgs.nixlore.dev>
In-Reply-To: <118662@nixpkgs.nixlore.dev>
References: <118662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118662#issuecomment-814804910
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it not work to
```nix
fetchzip {
  # ...
  nativeBuildInputs = [
    (writeScript "unpackhook" ''
      unpackTar() {
        tar xf "$1"
      }
      unpackCmdHooks+=(unpackTar)
    '')
  ];
}
```
for just this edge case?
