From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcio: 0.3.0 -> 0.4.0
Date: Wed, 27 Apr 2022 15:28:22 +0000
Message-ID: <170639.rc859941436@nixpkgs.nixlore.dev>
In-Reply-To: <170639.rc859923977@nixpkgs.nixlore.dev>
References: <170639@nixpkgs.nixlore.dev> <170639.rc859923977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170639#discussion_r859941436
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fulcio/default.nix b/pkgs/tools/security/fulcio/default.nix
> @@ -55,19 +58,26 @@ buildGoModule rec {
> [...]
> +      Fulcio was designed to run as a centralized, public-good instance backed
> +      up by other transparency logs. Development is now underway to support
> +      different delegation models, and to deploy and run Fulcio as a
> +      disconnected instance.
> +    '';
>      license = licenses.asl20;
>      maintainers = with maintainers; [ lesuisse jk ];
> -    mainProgram = "fulcio-server";

```
If installable evaluates to a derivation, it will try to execute the program <out>/bin/<name>, where out is the primary output store path of the derivation, and name is the first of the following that exists:

      · The meta.mainProgram attribute of the derivation.
      · The pname attribute of the derivation.
      · The name part of the value of the name attribute of the derivation.
```
`pname` covers it

Also `0.3.0` had no binary "fulcio-server", it was added erroneously
