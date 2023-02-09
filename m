From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rPackages.quarto: add quarto dependency
Date: Thu, 09 Feb 2023 03:15:11 +0000
Message-ID: <215430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215430
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The quarto R packages requires the quarto-cli package at runtime. This PR adds quarto to the propagatedBuildInputs of the R package, but the input is not detected automatically at runtime. The R package relies on [two methods](https://quarto-dev.github.io/quarto-r/reference/quarto_path.html) to detect the quarto application, but neither seems to work:

1. QUARTO_HOME Variable
2. Sys.which("quarto")

What's the best way to configure the input in r-modules?
@jbedo @alexvorobiev

---
GitHub: https://github.com/NixOS/nixpkgs/pull/215430
base-commit: 179bff391b21001028b6cc3a3ff6f6de44b897a8
