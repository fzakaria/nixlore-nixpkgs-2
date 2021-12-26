From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oonf-olsrd2: init at 0.15.1
Date: Sun, 26 Dec 2021 17:37:45 +0000
Message-ID: <152255.rc775268129@nixpkgs.nixlore.dev>
In-Reply-To: <152255.patch.96931b60e984@nixpkgs.nixlore.dev>
References: <152255@nixpkgs.nixlore.dev> <152255.patch.96931b60e984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152255#discussion_r775268129
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oonf-olsrd2/default.nix b/pkgs/tools/networking/oonf-olsrd2/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  meta = {
> +    description = "An adhoc wireless mesh routing daemon";
> +    license = lib.licenses.bsd3;
> +    homepage = "http://olsr.org/";
> +    maintainers = with lib.maintainers; [ mkg20001 ];
> +    platforms = with lib.platforms; linux;
> +  };

```suggestion
  meta = with lib; {
    description = "An adhoc wireless mesh routing daemon";
    license = licenses.bsd3;
    homepage = "http://olsr.org/";
    maintainers = with maintainers; [ mkg20001 ];
    platforms = platforms.linux;
  };
```
Avoids the repetition of lib.
