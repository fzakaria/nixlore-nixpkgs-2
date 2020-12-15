From: "ntharim" <ntharim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaml-language-server: Fails to start due to missing `prettier` dependency
Date: Tue, 15 Dec 2020 13:09:11 +0000
Message-ID: <106449.c745276622@nixpkgs.nixlore.dev>
In-Reply-To: <106449@nixpkgs.nixlore.dev>
References: <106449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106449#issuecomment-745276622
X-GitHub-Login: ntharim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can fix this by overriding in [node-packages/default.nix](https://github.com/NixOS/nixpkgs/blob/ffe9244ee6110aafffe267dcd0de59821042986a/pkgs/development/node-packages/default.nix):

```nix
yaml-language-server = super.yaml-language-server.overrideAttrs (oldAttrs: {
  buildInputs = oldAttrs.buildInputs ++ [ pkgs.makeWrapper ];
  postInstall = ''
    wrapProgram "$out/bin/yaml-language-server" \
    --prefix NODE_PATH : ${self.prettier}/lib/node_modules
  '';
});
```
