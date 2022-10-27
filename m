From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn fails to build
Date: Thu, 27 Oct 2022 17:07:35 +0000
Message-ID: <197894.c1293824625@nixpkgs.nixlore.dev>
In-Reply-To: <197894@nixpkgs.nixlore.dev>
References: <197894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197894#issuecomment-1293824625
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to build this flake:

```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs?rev=f994293d1eb8812f032e8919e10a594567cf6ef7";
  };

  outputs = { nixpkgs, ... }: {
    packages.x86_64-linux.default = (import nixpkgs { system = "x86_64-linux"; }).omnisharp-roslyn;
  };
}
```

I'm not sure how that could be different from yours.  Could you try it?
