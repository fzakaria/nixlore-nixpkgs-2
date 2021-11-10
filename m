From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Wed, 10 Nov 2021 16:04:53 +0000
Message-ID: <121583.c965482086@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-965482086
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 Thanks a lot!

> Also the full regeneration of the registry file seems to be extremely slow. Was that the case for you too?

IIRC, the `meta.platforms` are not set by default for most VSCode extension packages, so rebuild on Hydra may happen only to some packages with custom build process. Beside, the main overhead to build most VSCode extensions comes from VSIX file downloading. For VSCode Marketplace users, the changes should not take a long time to apply, since the SHA256 for existing extensions are kept unchanged.
