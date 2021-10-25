From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnuradio: various updates
Date: Mon, 25 Oct 2021 08:27:55 +0000
Message-ID: <142557.c950660371@nixpkgs.nixlore.dev>
In-Reply-To: <142557@nixpkgs.nixlore.dev>
References: <142557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142557#issuecomment-950660371
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not reporting the gnss-sdr update issue upstream and I reverted the update here in the PR. Because, it's a bit hard to explain it upstream (because Nix is Nix) and I think it might be fixable by packaging https://github.com/google/cpu_features and making sure the subproject `volk_gnsssdr` uses the external `cpu_features` at:

https://github.com/gnss-sdr/gnss-sdr/blob/4e9bdd83b7538bbdfec34ee12a7293e8a97fab84/src/algorithms/libs/volk_gnsssdr_module/volk_gnsssdr/CMakeLists.txt#L273-L288

I'd also remove the `cpu_features` subdirectory there just to make sure the bundled version won't be used. If that won't help then perhaps something in the `CMakeLists.txt` file needs to be fixed.

Since I don't maintain gnss-sdr and there is no maintainer for it, I left a comment near the `version` attribute.
