From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Wed, 04 Aug 2021 12:45:16 +0000
Message-ID: <129432.c892627005@nixpkgs.nixlore.dev>
In-Reply-To: <129432@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#issuecomment-892627005
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My PR was primarily focused on the SDK and IPP-Crypto library (a dependency), as the goal is to provide a reproducible SDK build, fully built from source, which can be used as a building block in user-defined enclaves, thus allowing these enclaves to also be built reproducibly. This is very important for audits.

I wholeheartedly agree that having a fully reproducible SDK is very important and that reproducibility didn't yet get the attention it should. Ideally, we'd have bit-perfect reproducibility of the SDK and all its (transitive) dependencies (maybe similar to [what we have for the minimal ISO](https://r13y.com)). Therefore, it makes a lot of sense to integrate your efforts and we should continue to go down that road. 

Maybe an incremental approach makes sense: First, add working packages for the SDK and PSW. Together with a module, this would already allow anybody to create and test SGX applications on NixOS. This is what the present PR does. Second, make the SDK reproducible. As far as I understand, this also requires upstream changes and, ideally, Intel should also adopt the approach we come up with to supersede the Nix derivation they—after a fashion—currently use. I don't know how eager they are to achieve proper reproducibility with Nix although it makes a lot of sense for all parties involved. Nevertheless, we should push for that. Happy to lend a hand and join forces.
