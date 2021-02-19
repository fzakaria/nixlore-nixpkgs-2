From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Fri, 19 Feb 2021 13:42:01 +0000
Message-ID: <104712.rc579193324@nixpkgs.nixlore.dev>
In-Reply-To: <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.patch.0c0b84b48a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r579193324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/wfuzz.nix b/pkgs/tools/security/wordlists/wfuzz.nix
> @@ -0,0 +1,26 @@
> [...]
> +    mkdir -p $out/share
> +    cp -R "$src/" "$out/share/${shared}"
> +  '';
> +
> +  passthru = { inherit shared; };
> +
> +  meta = with stdenv.lib; {
> +    inherit (pkgs.wfuzz.meta) license homepage;

```suggestion
    inherit (wfuzz.meta) license homepage;
```
