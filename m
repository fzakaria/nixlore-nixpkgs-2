From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Wed, 26 Jul 2023 01:02:45 +0000
Message-ID: <242666.c1650810045@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1650810045
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is an example of what I have in mind: Wine is built with the 10.12 SDK. It depends on MoltenVK, which is built with the 11.0 SDK. MoltenVK is a `builtInput`. Would that change under this scheme?

That should be ok if whichever package uses the non-default SDK does so explicitly in the package derivation, like the `stdenv'` example you posted above.

However what does that mean for a consumer of those packages? Does that mean that changing the default SDK at the package set level would only apply to certain packages? Hopefully packages using a specific non-default SDK would be the exception, and once we have many SDKs, we can have package specify the minimum SDK version, and then they can use either that, or the default SDK version, if the default SDK version is new enough. That would let consumers override both the host and target platforms to be newer than the current nixpkgs default, and have the packages pick it up.

Example of which SDK would be used to build packages:
| Package | `apple_sdk_10_12` | `apple_sdk_11_0` | `apple_sdk_12_0` |
| -- | -- | -- | -- |
| `moltenvk` | 11.0 | 11.0 | 12.0 |
| `wine` | 10.12 | 11.0 | 12.0 |
