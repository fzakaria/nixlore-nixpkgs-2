From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs-migrator: 1.7.1 -> 2.0.2
Date: Fri, 25 Feb 2022 12:03:11 +0000
Message-ID: <161547.rc814713537@nixpkgs.nixlore.dev>
In-Reply-To: <161547.patch.2ff6ffe70b8b@nixpkgs.nixlore.dev>
References: <161547@nixpkgs.nixlore.dev> <161547.patch.2ff6ffe70b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161547#discussion_r814713537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ipfs-migrator/all-migrations.nix b/pkgs/applications/networking/ipfs-migrator/all-migrations.nix
> @@ -0,0 +1,63 @@
> [...]
> +  fs-repo-common = pname: version: buildGoModule {
> +    inherit pname version;
> +    inherit (ipfs-migrator-unwrapped) src;
> +    sourceRoot = "source/${pname}";
> +    vendorSha256 = null;
> +    doCheck = false;
> +    meta = ipfs-migrator-unwrapped.meta // {
> +      mainProgram = "${pname}";

```suggestion
      mainProgram = pname;
```
