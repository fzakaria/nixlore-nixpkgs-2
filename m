From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envchain: init at 1.0.1
Date: Tue, 24 Nov 2020 22:44:44 +0000
Message-ID: <99978.rc529959578@nixpkgs.nixlore.dev>
In-Reply-To: <99978.patch.dc83d21140cb@nixpkgs.nixlore.dev>
References: <99978@nixpkgs.nixlore.dev> <99978.patch.dc83d21140cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99978#discussion_r529959578
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/envchain/default.nix b/pkgs/tools/misc/envchain/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = {
> +    description = "Set environment variables with macOS keychain or D-Bus secret service";
> +    homepage = "https://github.com/sorah/envchain";
> +    license = stdenv.lib.licenses.mit;
> +    platforms = stdenv.lib.platforms.unix;
> +    maintainers = with stdenv.lib.maintainers; [ bbigras ];
> +  };
> +}

```suggestion
  meta = with stdenv.lib; {
    description = "Set environment variables with macOS keychain or D-Bus secret service";
    homepage = "https://github.com/sorah/envchain";
    license = licenses.mit;
    platforms = platforms.unix;
    maintainers = with maintainers; [ bbigras ];
  };
}
```
