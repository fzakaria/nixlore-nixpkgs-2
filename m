From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Mon, 09 Oct 2023 03:04:26 +0000
Message-ID: <235226.c1752284686@nixpkgs.nixlore.dev>
In-Reply-To: <235226@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#issuecomment-1752284686
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nviets Thanks for the report. I didn't notice that since I was working with a WSL that handled LD_LIBRARY_PATH differently.
> am I handling the R library build correctly because I'm not sure if its supposed to reference the /build/* directory like that 

All the built libraries and binaries are contained under $dev, and the directory tree follows the output location in [the official documentation](https://catboost.ai/en/docs/installation/build-native-artifacts#targets).

@SomeoneSerge Thanks for investigating the runpath issue.
Is this an issue that should be fixed in magma rather than catboost?
