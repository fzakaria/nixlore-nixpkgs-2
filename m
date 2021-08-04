From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/sgx: init
Date: Wed, 04 Aug 2021 03:58:18 +0000
Message-ID: <129432.c892342203@nixpkgs.nixlore.dev>
In-Reply-To: <129432@nixpkgs.nixlore.dev>
References: <129432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129432#issuecomment-892342203
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @CitadelCore, @veehaitch, @arcz, and @SuperSandro2000, I am a bit confused about what to do with my PR at https://github.com/NixOS/nixpkgs/pull/126990. It has received reviews from @arcz and @SuperSandro2000 which I have tried to address as best as I could so far. @arcz has also been helping to improve the nix pkg for the IPP Crypto library in the original PR (https://github.com/NixOS/nixpkgs/pull/126990). His proof-of-concept is at https://github.com/arcz/nixpkgs/tree/553f8e22d35ef060f5c4de19d0d0d575206c9a66/pkgs/os-specific/linux/sgx-sdk.

My PR was primarily focused on the SDK and IPP-Crypto library (a dependency), as the goal is to provide a reproducible SDK build, fully built from source, which can be used as a building block in user-defined enclaves, thus allowing these enclaves to also be built reproducibly. _This is very important for audits._

After consulting with Intel, I did not bother to work on the PSW, because from the point of view of reproducible enclave builds, the PSW is not involved, as it's a runtime component.

Now, my understanding is that this PR addresses a broader set of concerns, most notably that of making the SGX SDK & PSW available on NixOS, which is great.

It does not however fully address the issue of reproducible builds, as pointed out in comments https://github.com/NixOS/nixpkgs/pull/129432#issuecomment-877540901 & 
https://github.com/NixOS/nixpkgs/pull/129432#issuecomment-877565028. The IPP Crypto library can be built from source, and from the point of view of reproducible builds and audits my understanding is that it's preferable to do so, as explained in the comments.

So this brings us back to the opening statement of this comment, which is that we have 2 _partially_ overlapping pull requests, both proposing to add a package for the SGX SDK.

Moreover, in addition to the two PRs, we have works in:

* @veehaitch: https://github.com/yaxitech/nix-linux-sgx
* @arcz: https://github.com/arcz/nixpkgs/tree/553f8e22d35ef060f5c4de19d0d0d575206c9a66/pkgs/os-specific/linux/sgx-sdk
* @sbellem: https://github.com/initc3/nix-linux-sgx

It seems to me that a consolidating effort would make sense (?) ... Any feedback welcome!

Please note that I am new to the nix community, and hence I am not aware of how this particular repository manages its very high number of pull requests.
