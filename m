From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sun, 23 Oct 2022 18:32:05 +0000
Message-ID: <121583.c1288171704@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-1288171704
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is still relevant, and it should already work on extensions that doesn't require custom build process.

We could also handle the extensionPack that comes along an extension with the new framework. It's rather easy to implement.

There are some problems, through:

*   I wonder if the overlay-style build process abstraction in this PR would be over-enginneering.

*   The custom build process (for extensions which needs more than unpack-and-installing to get built) needs to be ported manually to the new framework. It could be shared between registries once the name issues mentioned below could be resolved.

*   Extensions are identified with their `publisher.name`, which is generally the same accross registries. The package attribute name of each extension is usually identical to its `publisher.name`. However, the exceptions are not neglectable. One example of the name-nad-attribute mismatch is the package identified as `"bbenoist.Nix"` being renamed from `vscode-extensions.bbenoist.Nix` to `vscode-extensions.bbenoist.nix`. Should we just insist that the attribute be identical to `publisher.name` in this new framework? The naming difference between registries should be a rather mild problem, as custom build process can be mapped to different names.
