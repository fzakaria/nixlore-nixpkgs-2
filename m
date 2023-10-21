From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wordlists: init
Date: Sat, 21 Oct 2023 13:58:16 +0000
Message-ID: <260240.rc1367734316@nixpkgs.nixlore.dev>
In-Reply-To: <260240.patch.614e7213777c@nixpkgs.nixlore.dev>
References: <260240@nixpkgs.nixlore.dev> <260240.patch.614e7213777c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260240#discussion_r1367734316
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seclists/package.nix b/pkgs/by-name/se/seclists/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "395c945627196b6172e6e83a014c964f805e8d48";
> +    hash = "sha256-dR48TxMGjUU++J4I0q7dL79LJJ53dh8IASp+inGKnmg=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/wordlists/seclists
> +    cp -R Discovery Fuzzing IOCs Miscellaneous Passwords Pattern-Matching Payloads Usernames Web-Shells \
> +      $out/share/wordlists/seclists

If you don't want to maintain the list of word lists here, you could match on directories that look like a word list.

```suggestion
    find . -maxdepth 1 -type d -regextype posix-extended -regex '^./[A-Z].*' -exec cp -R {} $out/share/wordlists/seclists \;
```
