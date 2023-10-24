From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.difference`: init
Date: Tue, 24 Oct 2023 09:46:57 +0000
Message-ID: <259065.rc1369895853@nixpkgs.nixlore.dev>
In-Reply-To: <259065.patch.50df7f977548@nixpkgs.nixlore.dev>
References: <259065@nixpkgs.nixlore.dev> <259065.patch.50df7f977548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259065#discussion_r1369895853
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/internal.nix b/lib/fileset/internal.nix
> @@ -638,4 +638,66 @@ rec {
> [...]
> +            fileset2._internalBaseComponents
> +        );
> +
> +      # The filesetTree's need to have the same base path in order to be able to compute the difference between them.
> +      tree2 =
> +        if commonBaseComponentsLength == length fileset1._internalBaseComponents then
> +          # The common prefix is the same as the first path, so the second path is equal or longer.
> +          # We need to shorten the second arguments tree to the same base path as the first one

Not clear to me why.
What is `tree2` for?
