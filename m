From: "charmoniumQ" <charmoniumQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xonsh adds unwanted entries to PATH
Date: Tue, 07 Nov 2023 19:18:37 +0000
Message-ID: <248978.c1799669615@nixpkgs.nixlore.dev>
In-Reply-To: <248978@nixpkgs.nixlore.dev>
References: <248978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248978#issuecomment-1799669615
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the recommended way to do this is to add an override to xonsh.

```
      (pkgs.xonsh.override {
        extraPackages = pypkgs: ps: [ ps.requests ];
      })
```

See https://github.com/NixOS/nixpkgs/pull/240246
