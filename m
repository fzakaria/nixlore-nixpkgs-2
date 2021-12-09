From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] yarn2nix: use sha512 by default
Date: Thu, 09 Dec 2021 14:02:49 +0000
Message-ID: <149834.rc765817514@nixpkgs.nixlore.dev>
In-Reply-To: <149834.patch.40c96df4736e@nixpkgs.nixlore.dev>
References: <149834@nixpkgs.nixlore.dev> <149834.patch.40c96df4736e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149834#discussion_r765817514
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha512.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha512.js
> @@ -46,21 +46,21 @@ async function fixPkgAddMissingSha1(pkg) {
>      return pkg
>    }
>  
> -  const [url, sha1] = pkg.resolved.split('#', 2)
> +  const [url, sha512] = pkg.resolved.split('#', 2)

As mentioned, I am not sure if `resolved` field can contain anything other than `sha1`. Will prolly need to scour https://github.com/yarnpkg/yarn
