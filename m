From: "ja0nz" <ja0nz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 0.4.0 -> 0.5.5
Date: Wed, 01 Feb 2023 09:27:24 +0000
Message-ID: <211810.c1411732097@nixpkgs.nixlore.dev>
In-Reply-To: <211810@nixpkgs.nixlore.dev>
References: <211810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211810#issuecomment-1411732097
X-GitHub-Login: ja0nz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Strange that with all the hype around bun, no one seems to be caring about this.

You may use an overlay in the meantime
```nix
 bunOverlay = self: super: {
    bun = super.bun.overrideAttrs (attr: {
      version = "0.5.4";
      src = super.fetchzip {
        url =
          "https://github.com/oven-sh/bun/releases/download/bun-v${self.bun.version}/bun-linux-x64.zip";
        sha256 = "O7PAj7cHBr7MhXyefY9W8viU95LphU7avaud3JsEzfA=";
      };
    });
  };
```
