From: "thall" <thall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn sets $NODE env variable to the node version from nix which breaks some usages
Date: Mon, 20 Dec 2021 12:21:57 +0000
Message-ID: <145634.c997876494@nixpkgs.nixlore.dev>
In-Reply-To: <145634@nixpkgs.nixlore.dev>
References: <145634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145634#issuecomment-997876494
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With overlay:
```
nixpkgs.overlays = [(
  self: super: {
    yarn = super.yarn.override {
      nodejs = pkgs.nodejs-16_x;
    };
  }
)];
```
