From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Wed, 30 Jun 2021 07:58:55 +0000
Message-ID: <128749.c871182264@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-871182264
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this is just a draft implementation. One thing that is puzzling me right now is that with the following expression, the output directory simply disappears after build:

```nix
pkgs.nodePackages.fetchNodeModules {
  src = pkgs.fetchFromGitHub {
    owner = "nttgin";
    repo = "BGPalerter";
    rev = "v1.28.1";
    sha256 = "sha256-Y0atkJfZxjUOGPQ3goXS/YD5SsX9ZjpbM0Nc5IuaFP4=";
  };

  makeTarball = false;
  exposeBin = true;
  sha256 = "sha256-T9W96csyA+/fwFs1eNccslx5qcbVTpAtqLM1Xd32tk4=";
}
```

Would like to know if this problem is reproducible by others and what the solution is.
