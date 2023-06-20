From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathcomp-infotheo: 0.5.1 -> 0.5.2
Date: Tue, 20 Jun 2023 09:14:25 +0000
Message-ID: <238729.rc1234980971@nixpkgs.nixlore.dev>
In-Reply-To: <238729.patch.4c6d5fbc2bde@nixpkgs.nixlore.dev>
References: <238729@nixpkgs.nixlore.dev> <238729.patch.4c6d5fbc2bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238729#discussion_r1234980971
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/mathcomp-infotheo/default.nix b/pkgs/development/coq-modules/mathcomp-infotheo/default.nix
> @@ -7,8 +7,10 @@ mkCoqDerivation {
>    inherit version;
>    defaultVersion = with lib.versions; lib.switch [ coq.version mathcomp-analysis.version] [
>      { cases = [ (range "8.15" "8.16") (range "0.5.4" "0.6.2") ]; out = "0.5.1"; }
> +    { cases = [ (isGe "8.17") (isGe "0.6.0") ];                  out = "0.5.2"; }

```suggestion
    { cases = [ (isGe "8.17") (isGe "0.6.0") ];                  out = "0.5.2"; }
    { cases = [ (range "8.15" "8.16") (range "0.5.4" "0.6.2") ]; out = "0.5.1"; }
```
here it's equivalent, all cases being exclusive, but since it's a match we usually write the most recent version on top
