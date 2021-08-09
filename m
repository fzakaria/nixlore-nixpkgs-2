From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpPackages.composer does not pick up php.withExtensions
Date: Mon, 09 Aug 2021 11:57:32 +0000
Message-ID: <132972.c895162544@nixpkgs.nixlore.dev>
In-Reply-To: <132972@nixpkgs.nixlore.dev>
References: <132972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132972#issuecomment-895162544
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, do this instead:

```
environment.systemPackages =
let
  php' = pkgs.php.buildEnv {
    extensions = { enabled, all }: enabled ++ [ all.xsl ];
    extraConfig = ''
      memory_limit = 64G
    '';
  };
in
[
  php'.packages.composer
];
```
