From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: add passthru.updateScript
Date: Thu, 13 Apr 2023 06:23:17 +0000
Message-ID: <223436.rc1165055522@nixpkgs.nixlore.dev>
In-Reply-To: <223436.patch.8fb87b6f1cbf@nixpkgs.nixlore.dev>
References: <223436@nixpkgs.nixlore.dev> <223436.patch.8fb87b6f1cbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223436#discussion_r1165055522
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsboat/default.nix b/pkgs/applications/networking/feedreaders/newsboat/default.nix
> @@ -55,9 +55,14 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
>    meta = with lib; {
>      homepage    = "https://newsboat.org/";
>      description = "A fork of Newsbeuter, an RSS/Atom feed reader for the text console";
> +    changelog   = "https://github.com/newsboat/newsboat/blob/r${version}/CHANGELOG.md";

Can you rebase? `ofborg` says `changelog` is already present there:

```
       error: attribute 'changelog' already defined at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/applications/networking/feedreaders/newsboat/default.nix:64:5

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/applications/networking/feedreaders/newsboat/default.nix:66:5:

           65|     description = "A fork of Newsbeuter, an RSS/Atom feed reader for the text console";
           66|     changelog   = "https://github.com/newsboat/newsboat/blob/r${version}/CHANGELOG.md";
             |     ^
```
