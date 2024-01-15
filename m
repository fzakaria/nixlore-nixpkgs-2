From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 10:37:16 +0000
Message-ID: <133542.rc1452207253@nixpkgs.nixlore.dev>
In-Reply-To: <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.patch.764d15f59f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r1452207253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,100 +1,96 @@
> [...]
> +        '' + lib.optionalString (lib.elem "qt" buildFlavors) ''
> +          wrapQtApp $out/bin/pinentry-qt
> +        '';
> +
> +      passthru = { flavors = buildFlavors; };
> +
> +      meta = with lib; {
> +        homepage = "http://gnupg.org/aegypten2/";

```suggestion
        homepage = "https://gnupg.org/software/pinentry/index.html";
```
that seems to be a random website about some project they once did. Maybe we should list the pinentry site instead which is rather small but more fitting.
