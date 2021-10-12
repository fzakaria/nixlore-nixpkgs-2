From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Tue, 12 Oct 2021 06:18:51 +0000
Message-ID: <138274.rc726793505@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#discussion_r726793505
X-GitHub-Login: vbgl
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

Please drop this change from this PR (unrelated and arguably wrong).
