From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add packaging README regarding release versioning
Date: Sat, 20 May 2023 01:17:21 +0000
Message-ID: <224483.c1555408840@nixpkgs.nixlore.dev>
In-Reply-To: <224483@nixpkgs.nixlore.dev>
References: <224483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224483#issuecomment-1555408840
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for not pushing forward this issue for a bit! Life's been busy.

It doesn't feel like we have consensus on the general approach to take here, per the discussion thread above.

For this release specifically, I think our two options are basically:

1. 23.05 with k3s 1.26, backport 1.27 to it once it's packaged
2. 23.05 with k3s 1.25 + 1.26, backport 1.27 once it's packaged.

The argument against 2 is that 1.25 will go EOL in october, before NixOS 23.05 is EOL.

The argument for 2 is that some parts of the k8s ecosystem may require 1.25 still (and it is still supported, even though it EOLs before the nixos release), and so if you want both updates for k3s and a supported nixos version, that's the only solution.

@yajo brought up rancher as an example of software that still only supports 1.25.

I don't think software lagging that far behind on k8s versions is common though, and I haven't personally had issues requiring me to stick on an old version within 6 months of its EOL date yet.

My personal preference remains to do option 1 above. I personally don't think we want to ship software that will go EOL as part of a NixOS release branch, and if someone wants to maintain 1.25 on nixpkgs-unstable right up until it goes EOL, I think that might be a better compromise.

@yajo does the above work for you, and seem like a reasonable path forward for this release?
