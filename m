From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orocos-kdl: 1.4.0 -> 1.5.0
Date: Wed, 14 Jul 2021 01:17:36 +0000
Message-ID: <126794.c879508220@nixpkgs.nixlore.dev>
In-Reply-To: <126794@nixpkgs.nixlore.dev>
References: <126794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126794#issuecomment-879508220
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also split the outputs (e.g. `outputs = [ "out" "dev" ]`) in order to prevent Eigen from becoming part of the runtime closure. Unfortunately, it looks like there are several places where `orocos-kdl` assumes `lib` and `include` are installed to the same prefix, so this will need a patch.
