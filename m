From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Fri, 20 Oct 2023 14:04:00 +0000
Message-ID: <254813.rc1367021314@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1367021314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/default.nix b/pkgs/tools/networking/rosenpass/default.nix
> @@ -1,85 +1,51 @@
> [...]
>    meta = with lib; {
>      description = "Build post-quantum-secure VPNs with WireGuard!";
>      homepage = "https://rosenpass.eu/";
>      license = with licenses; [ mit /* or */ asl20 ];
>      maintainers = with maintainers; [ wucke13 ];
> -    platforms = platforms.all;
> +    platforms = [ "aarch64-darwin" "aarch64-linux" "x86_64-darwin" "x86_64-linux" ];
> +    mainProgram = pname;

```suggestion
    mainProgram = "rosenpass";
```
this shouldn't be done because that's the fall back and appending to pname like adding a -wrapped shouldn't change this.
