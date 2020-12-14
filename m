From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: refactor
Date: Mon, 14 Dec 2020 17:21:05 +0000
Message-ID: <105877.rc542563017@nixpkgs.nixlore.dev>
In-Reply-To: <105877.rc542544114@nixpkgs.nixlore.dev>
References: <105877@nixpkgs.nixlore.dev> <105877.rc542544114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105877#discussion_r542563017
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/tlc/default.nix b/pkgs/development/coq-modules/tlc/default.nix
> @@ -1,41 +1,24 @@
> [...]
> +  display-version = { tlc = false; };
> +  default-version = with versions; switch coq.coq-version [
> +    { case = is_ge "8.10"; out = "20200328"; }
> +    { case = is_ge "8.6";  out = "20181116"; }
> +  ] null;
> +  release."20200328".sha256 = "16vzild9gni8zhgb3qhmka47f8zagdh03k6nssif7drpim8233lx";
> +  release."20181116".sha256 = "0iv6f6zmrv2lhq3xq57ipmw856ahsql754776ymv5wjm88ld63nm";
> +  release."20181116".domain = "tlc.gforge.inria.fr";

This tarball does not correspond to any actual git tag. But I don't think there is much doubt on which commit this represents. If you want, we can open an issue on the GitHub repo to ask for this tag to be created.
