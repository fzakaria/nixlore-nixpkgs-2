From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Tue, 12 Oct 2021 07:10:33 +0000
Message-ID: <138274.rc726823497@nixpkgs.nixlore.dev>
In-Reply-To: <138274.rc726793505@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev> <138274.rc726793505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#discussion_r726823497
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/interval/default.nix b/pkgs/development/coq-modules/interval/default.nix
> @@ -6,9 +6,8 @@ mkCoqDerivation rec {
> [...]
>    defaultVersion = with lib.versions; lib.switch coq.coq-version [
> -    { case = isGe "8.8" ;        out = "4.3.0"; }
> -    { case = range "8.8" "8.12"; out = "4.0.0"; }
> -    { case = range "8.7" "8.11"; out = "3.4.2"; }
> +    { case = range "8.8" "8.13"; out = "4.3.0"; }
> +    { case = isEq  "8.7";        out = "3.4.2"; }
>      { case = range "8.5" "8.6";  out = "3.3.0"; }
>    ] null;

The entire change to this file or the second line? If that's the second line, then I can certainly revert that but my point for doing this kind of change was that `defaultVersion` is not about providing "correct" version constraints but about having a way to decide which version to use based on the version of Coq and having overlapping ranges is not helpful in this respect (it rather makes the code less clear). (Similarly for the removed case that was just never reached.)
