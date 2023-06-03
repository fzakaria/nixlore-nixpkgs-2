From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lenpaste: init at 1.3
Date: Sat, 03 Jun 2023 19:09:18 +0000
Message-ID: <235623.rc1215733600@nixpkgs.nixlore.dev>
In-Reply-To: <235623.patch.84147995a72c@nixpkgs.nixlore.dev>
References: <235623@nixpkgs.nixlore.dev> <235623.patch.84147995a72c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235623#discussion_r1215733600
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/lenpaste/default.nix b/pkgs/servers/lenpaste/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mv $out/bin/cmd $out/bin/lenpaste
> +  '';
> +
> +  meta = with lib; {
> +    description = "Open source analogue of pastebin.com. There is its own API.";
> +    homepage = "https://git.lcomrade.su/root/lenpaste";
> +    license = licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ vector1dev ];

```suggestion
    maintainers = with maintainers; [ vector1dev ];
```

Nit (because `maintainers` is already in the scope due to the `with lib;` above.
Alternatively, drop the `with lib;` and replace `licenses.agpl3Plus;` with `lib.licenses.agpl3Plus;`
