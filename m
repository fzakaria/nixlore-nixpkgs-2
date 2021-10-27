From: "coderofsalvation" <coderofsalvation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searx: 1.0.0 -> 1.0.1
Date: Wed, 27 Oct 2021 11:57:06 +0000
Message-ID: <143121.rc737389653@nixpkgs.nixlore.dev>
In-Reply-To: <143121.rc737347563@nixpkgs.nixlore.dev>
References: <143121@nixpkgs.nixlore.dev> <143121.rc737347563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143121#discussion_r737389653
X-GitHub-Login: coderofsalvation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
> @@ -59,6 +59,8 @@ toPythonModule (buildPythonApplication rec {
>    pythonImportsCheck = [ "searx" ];
>  
>    postInstall = ''
> +    # change default password (otherwise it wont run)
> +    sed -i 's/ultrasecretkey/'$RANDOM'/g' $out/lib/python*/site-packages/searx/settings.yml

Hm..let me first point out that I've incorrectly introduced the word `default password` while I actually meant `default secretkey` (which is used to sign requests with).
My apoligies for not being clear (I've removed all occurences of password in the PR and text above).
In other words, the user doesn't have to enter this as a passphrase.
Therefore, replacing the default secretkey with another one would not help (the new attackvector would simply move from the hardcoded secretkey in `settings.yml` to another one in `default.nixl` ).
Does $RANDOM make more sense now?
