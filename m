From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-branchless: add patch for test failures with latest Git
Date: Sun, 24 Jul 2022 05:31:19 +0000
Message-ID: <182370.rc928198371@nixpkgs.nixlore.dev>
In-Reply-To: <182370.patch.4bf8e97a9e14@nixpkgs.nixlore.dev>
References: <182370@nixpkgs.nixlore.dev> <182370.patch.4bf8e97a9e14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182370#discussion_r928198371
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix b/pkgs/applications/version-management/git-and-tools/git-branchless/default.nix
> @@ -48,6 +48,14 @@ rustPlatform.buildRustPackage rec {
>      "--skip=test_next_ambiguous_interactive"
>    ];
>  
> +  patches = [
> +    (fetchpatch {

I would be ok, with pulling patches. It sometimes can take a while depending on the project before a release
appears:

```suggestion
    # fixed in next release
    (fetchpatch {
```
