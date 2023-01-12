From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: R Package Support
Date: Thu, 12 Jan 2023 00:22:13 +0000
Message-ID: <208446.c1379650779@nixpkgs.nixlore.dev>
In-Reply-To: <208446@nixpkgs.nixlore.dev>
References: <208446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208446#issuecomment-1379650779
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no need to have the R output from this derivation be part of rPackages, indeed as rPackages is generated from CRAN it would be best not to and to keep rPackages purely CRAN/BioC, allowing users a choice between CRAN official and this GPU accelerated version. If this derivation propagates `R_LIBS_SITE` as the generic CRAN builder does it can be used with `rWrapper`.
