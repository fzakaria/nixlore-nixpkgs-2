From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hyperpotamus: init at 0.38.2
Date: Sat, 10 Apr 2021 14:42:37 +0000
Message-ID: <118992.rc611053117@nixpkgs.nixlore.dev>
In-Reply-To: <118992.patch.b79b14ac0492@nixpkgs.nixlore.dev>
References: <118992@nixpkgs.nixlore.dev> <118992.patch.b79b14ac0492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118992#discussion_r611053117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hyperpotamus/default.nix b/pkgs/tools/networking/hyperpotamus/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +let
> +  version = "0.38.2";
> +in
> +(import ./hyperpotamus.nix {
> +  inherit pkgs;
> +  inherit (stdenv.hostPlatform) system;
> +})."hyperpotamus-${version}".override {
> +  meta = {

```suggestion
  meta = with lib; {
```
