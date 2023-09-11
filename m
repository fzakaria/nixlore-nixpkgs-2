From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] der-ascii: init at unstable-2022-01-18
Date: Mon, 11 Sep 2023 21:22:08 +0000
Message-ID: <215137.rc1322087072@nixpkgs.nixlore.dev>
In-Reply-To: <215137.patch.d5f2be64d01c@nixpkgs.nixlore.dev>
References: <215137@nixpkgs.nixlore.dev> <215137.patch.d5f2be64d01c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215137#discussion_r1322087072
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/der-ascii/default.nix b/pkgs/tools/security/der-ascii/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  ldflags = [ "-s" "-w" ];
> +
> +  meta = with lib; {
> +    description = ''
> +      A small human-editable language to emit DER or BER encodings of ASN.1
> +      structures and malformed variants of them
> +    '';
> +    homepage = "https://github.com/google/${pname}";

In review for other derivations I've been encouraged to not use variable indirection for the `homepage` since it seldom changes and makes it harder to click this as a valid URL.

```suggestion
    homepage = "https://github.com/google/der-ascii";
```
