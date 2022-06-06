From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce a type for options that contain the path to a secret file
Date: Mon, 06 Jun 2022 17:15:49 +0000
Message-ID: <174978.rc890362204@nixpkgs.nixlore.dev>
In-Reply-To: <174978.patch.fa226aa3bbc1@nixpkgs.nixlore.dev>
References: <174978@nixpkgs.nixlore.dev> <174978.patch.fa226aa3bbc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174978#discussion_r890362204
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -395,6 +396,35 @@ rec {
> [...]
> +          let res = {
> +            type = "derivation";
> +            name = "secretFileMadeWorldReadable";
> +            outPath = "${path}";
> +            outputs = [ "out" ];
> +            out = res;
> +            outputName = "out";
> +            canBePublic = true;

how about something simpler:
```suggestion
            inherit path;
            __toString = r: r.path;
            canBePublic = true;
```
