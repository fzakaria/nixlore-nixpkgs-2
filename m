From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Fri, 19 Feb 2021 13:43:12 +0000
Message-ID: <104712.rc579194121@nixpkgs.nixlore.dev>
In-Reply-To: <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r579194121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/nmap.nix b/pkgs/tools/security/wordlists/nmap.nix
> @@ -0,0 +1,33 @@
> [...]
> +    mkdir -p $out/share
> +    install -m 444 -D $src $out/share/${shared}
> +  '';
> +
> +  passthru = { inherit shared; };
> +
> +  meta = with stdenv.lib; {
> +    inherit (pkgs.nmap.meta) homepage license;

```suggestion
    inherit (nmap.meta) homepage license;
```
