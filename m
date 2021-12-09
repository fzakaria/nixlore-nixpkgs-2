From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] yarn2nix: use sha512 by default
Date: Thu, 09 Dec 2021 14:00:25 +0000
Message-ID: <149834.rc765815111@nixpkgs.nixlore.dev>
In-Reply-To: <149834.patch.40c96df4736e@nixpkgs.nixlore.dev>
References: <149834@nixpkgs.nixlore.dev> <149834.patch.40c96df4736e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149834#discussion_r765815111
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha512.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha512.js
> @@ -34,7 +34,7 @@ function getSha1(url) {
>  }
>  
>  // Object -> Object
> -async function fixPkgAddMissingSha1(pkg) {
> +async function fixPkgAddMissingSha512(pkg) {
>    // local dependency

I would also add something like

```
if (pkg.integrity) {
  return pkg;
}
```

as according to my understanding, `integrity` has priority over the hash in `resolved`.
