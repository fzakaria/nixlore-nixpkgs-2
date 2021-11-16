From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Tue, 16 Nov 2021 09:39:52 +0000
Message-ID: <146058.c970092741@nixpkgs.nixlore.dev>
In-Reply-To: <146058@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#issuecomment-970092741
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of building the samples as part of the `installCheckPhase`, I created individual derivations for each sample. Those derivations use `sgx-sdk` as a build input. The setup hook makes sure the environment of the downstream derivation is initialized appropriately. 

I added the samples to `passthru.tests` of the `sgx-sdk` derivation. @GrahamcOfBorg runs those tests automatically. To run them manually, execute the following command from the root of your `nixpkgs` checkout: `nix-build -A sgx-sdk.tests`.

I guess that's it. I'd suggest we do the update to `2.15` in another PR following this one. Would appreciate it if you, @sbellem and @arcz, could take a look.
