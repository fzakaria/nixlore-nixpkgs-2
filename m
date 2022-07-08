From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flake: add Nixpkgs default arguments as input
Date: Fri, 08 Jul 2022 11:41:50 +0000
Message-ID: <160061.rc916736870@nixpkgs.nixlore.dev>
In-Reply-To: <160061.rc916725207@nixpkgs.nixlore.dev>
References: <160061@nixpkgs.nixlore.dev> <160061.rc916725207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061#discussion_r916736870
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -3,7 +3,9 @@
>  {
>    description = "A collection of packages for the Nix package manager";
>  
> -  outputs = { self }:
> +  inputs.parameters.url = "github:NixOS/nixpkgs/default-parameters";

I thought I created the branch. At the time, a branch seemed more suitable, because before the source tree abstraction branch, a relative path subflake still required a nar hash that matches the local file contents, whereas an input from a branch was more easily understood and more stable in terms of its implementation in the nix tool.

The default parameters were "empty" values like `[ ]` for overlays and `{ }` for `config`, and the default behavior emerges from having empty "overrides". So the defaults for these values wouldn't ever have to change, and the branch would most likely have only one commit referencing a tiny tree that's unrelated to trees in the normal branches. Putting it in a separate repo may have been more appropriate.
