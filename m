From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: etc
Date: Mon, 08 Mar 2021 14:25:11 +0000
Message-ID: <113661.rc589458152@nixpkgs.nixlore.dev>
In-Reply-To: <113661.rc579326519@nixpkgs.nixlore.dev>
References: <113661@nixpkgs.nixlore.dev> <113661.rc579326519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113661#discussion_r589458152
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/versions.nix b/lib/versions.nix
> @@ -35,15 +40,69 @@ rec {
> [...]
> +      => false
> +  */
> +  isGe = opTruncate versionAtLeast;
> +  isGt = opTruncate (flip versionOlder);
> +  isLe = opTruncate (flip versionAtLeast);
> +  isLt = opTruncate versionOlder;
> +  isEq = opTruncate preds.equal;
> +  range = low: high: preds.inter (versions.isGe low) (versions.isLe high);

I pushed a new commit with better explanations (basically what is up here modulo transformation from github PR comment to inline code comment).
