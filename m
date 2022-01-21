From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] types.singleLineStr: strings that don't contain '\n'
Date: Fri, 21 Jan 2022 08:17:34 +0000
Message-ID: <155522.rc789441938@nixpkgs.nixlore.dev>
In-Reply-To: <155522.rc789140961@nixpkgs.nixlore.dev>
References: <155522@nixpkgs.nixlore.dev> <155522.rc789140961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155522#discussion_r789441938
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -300,6 +300,19 @@ rec {
> [...]
> +    # Allow a newline character at the end and trim it in the merge function.
> +    singleLineStr =
> +      let
> +        inherit (strMatching "[^\n\r]*\n?") check merge;
> +      in
> +      mkOptionType {
> +        name = "singleLineStr";
> +        description = "string that doesn't contain [\\n\\r]";

I amended that.
