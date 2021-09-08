From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Update Release Notes 21.11, adding Dyalog APL to interpreters
Date: Wed, 08 Sep 2021 02:19:56 +0000
Message-ID: <137054.rc703974748@nixpkgs.nixlore.dev>
In-Reply-To: <137054@nixpkgs.nixlore.dev>
References: <137054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137054#discussion_r703974748
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dyalog/default.nix b/pkgs/development/interpreters/dyalog/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +                  --set SESSION_FILE $out/default.dse
> +
> +      ln -s $out/dyalog $out/bin/dyalog
> +    '';
> +
> +  meta = with lib; {
> +    description = "The Dyalog APL Programming Language";
> +    maintainers = with maintainers; [ "doyougnu" ];

The previous one is correct.

```suggestion
    maintainers = with maintainers; [ doyougnu ];
```

Can you add yourself to `maintainers/maintainer-list.nix` with a separate commit (commit message `maintainers: add doyougnu`)? Otherwise the CI will fail with `undefined variable 'doyougnu'`.
