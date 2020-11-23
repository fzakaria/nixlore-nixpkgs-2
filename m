From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckan 1.16.1 -> 1.29.2
Date: Mon, 23 Nov 2020 22:48:48 +0000
Message-ID: <95372.rc529046086@nixpkgs.nixlore.dev>
In-Reply-To: <95372.patch.289da2ab2318@nixpkgs.nixlore.dev>
References: <95372@nixpkgs.nixlore.dev> <95372.patch.289da2ab2318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95372#discussion_r529046086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ckan/default.nix b/pkgs/games/ckan/default.nix
> @@ -1,44 +1,34 @@
> [...]
>    '';
>  
>    meta = {
>      description = "Mod manager for Kerbal Space Program";
>      homepage = "https://github.com/KSP-CKAN/CKAN";
>      license = stdenv.lib.licenses.mit;
> -    maintainers = [ stdenv.lib.maintainers.Baughn ];
> +    maintainers = [ stdenv.lib.maintainers.Baughn stdenv.lib.maintainers.ymarkus ];

```suggestion
  meta = with stdenv.lib; {
...
    license = licenses.mit;
    maintainers = with maintainers; [ Baughn ymarkus ];
```
