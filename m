From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Fri, 28 May 2021 12:28:05 +0000
Message-ID: <121583.c850383405@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-850383405
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have one nix file per registry containing all it's extensions.

That's a great idea.

A straightforward way is to put the `registryRef` (current `mktplcRef`) or the hash value for one registry into a file, and put other build steps into another file.

The problems I have noticed when (manually) modifying the hashes of the current extension packages include:

*   The available versions in different registries may be different. Among cases with such cases, the newer versions are most likely provided by the official marketplace, and the latest version in the less-fresher registry would mostly (if not always) appear in the newer registry. Though not yet observed in the extensions, version changes may come with license/dependency/build method changes.
*   Very occasionally, the name (letter case) of the provider and extension in a very small amount of packages may be slightly different between registries. This can be resolved with attributes specific for nix, which is the approach (taken even before this PR) in `vscode-extensions/default.nix`. But for most of the packages, it sounds like unnecessary repetition.
