From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paco: use buildGoModule
Date: Fri, 27 Jan 2023 14:18:06 +0000
Message-ID: <212591.rc1089011932@nixpkgs.nixlore.dev>
In-Reply-To: <212591.rc1087223800@nixpkgs.nixlore.dev>
References: <212591@nixpkgs.nixlore.dev> <212591.rc1087223800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212591#discussion_r1089011932
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/paco/default.nix b/pkgs/development/compilers/paco/default.nix
> @@ -1,18 +1,29 @@
> [...]
> -  goPackagePath = "github.com/pacolang/paco";
> -  goDeps = ./deps.nix;
> +  vendorHash = "sha256-J0TKp1df5IWq3Irlzf1lvhWlXnP//MsVqs9M8TtEraw=";
> +
> +  patches = [
> +    # Set correct package path in go.mod
> +    (fetchpatch {
> +      url = "https://github.com/pacolang/paco/pull/1/commits/886f0407e94418d34c7e062c6857834aea3c99ac.patch";

Thanks for the clarification. @SuperSandro2000. 

> one or two of the others you have submitted were for different module names or repos

@qbit Nice catch! I assume you mean https://github.com/NixOS/nixpkgs/pull/212593. The canonical repo has been transfered from `gchaincl/httplab` to `qustavo/httplab`. I will fix it latter.

> could you include a link to the upstream pull request for these buildGoModule changes you are doing

Patches about Go Modules support in my rencent PRs are all from upstream repo if I recall correctly. I suppose I should have provided a PR link in addition to the commit url as you said. Thanks!
