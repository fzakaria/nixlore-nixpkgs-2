From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Thu, 08 Dec 2022 15:37:22 +0000
Message-ID: <175649.rc1043499738@nixpkgs.nixlore.dev>
In-Reply-To: <175649.rc1043269078@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.rc1043269078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1043499738
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ircd-hybrid/builder.sh b/nixos/modules/services/networking/ircd-hybrid/builder.sh
> @@ -1,3 +1,4 @@
> +if [ -e .attrs.sh ]; then source .attrs.sh; fi

$stdenv variable will not be set for the source below

The better way to fix these would be to do https://github.com/NixOS/nixpkgs/commit/983382de5b67a37b050acdd08aca8c6fde4e9f3a / use buildCommand but I wanted to keep the diffs small
