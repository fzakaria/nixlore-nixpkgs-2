From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: llama.cpp
Date: Tue, 21 Nov 2023 15:58:59 +0000
Message-ID: <224921.c1821202793@nixpkgs.nixlore.dev>
In-Reply-To: <224921@nixpkgs.nixlore.dev>
References: <224921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224921#issuecomment-1821202793
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Freed-Wu When you import `nixpkgs`, you can configure CUDA support. Try:

```nix
pkgs = import nixpkgs {
  inherit system;
  config = {
    allowUnfree = true;
    cudaSupport = true;
  };
};
```
