From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] File set combinators
Date: Mon, 24 Apr 2023 00:15:21 +0000
Message-ID: <222981.rc1174677532@nixpkgs.nixlore.dev>
In-Reply-To: <222981.rc1174593574@nixpkgs.nixlore.dev>
References: <222981@nixpkgs.nixlore.dev> <222981.rc1174593574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222981#discussion_r1174677532
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/default.nix b/lib/fileset/default.nix
> @@ -0,0 +1,580 @@
> [...]
> +          (directoryMatching (name: ! lib.sources.cleanSourceFilter name "directory"))
> +          (matching (file: ! lib.sources.cleanSourceFilter file.name file.type))
> +        ]);
> +
> +        /*
> +        Whether a path is contained in a file set. If the path points to a directory, the result is whether any file from that directory (recursively) is contained in the file set.
> +
> +        Same as `intersect path fileset == empty`, but more efficient

Ah right, typo in the docs here!
