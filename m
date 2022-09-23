From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Fri, 23 Sep 2022 21:16:59 +0000
Message-ID: <177272.rc979069930@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r979069930
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -117,6 +114,40 @@ let
> [...]
> +  # resolved warnings will be filtered
> +  generateWarnings = attrs: let
> +    issues = lib.pipe (attrs.meta.issues or []) [
> +      (lib.filter (issue: !(issue.resolved or false)))
> +    ];
> +    maintainerless = (if hasNoMaintainers attrs then [{
> +      kind = "maintainerless";
> +      message = "This package has no official maintainers";

Does it have unofficial maintainers? I think the distinction is pointless in this message.
