From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] yarn2nix: use sha512 by default
Date: Thu, 09 Dec 2021 13:58:42 +0000
Message-ID: <149834.rc765813567@nixpkgs.nixlore.dev>
In-Reply-To: <149834.patch.40c96df4736e@nixpkgs.nixlore.dev>
References: <149834@nixpkgs.nixlore.dev> <149834.patch.40c96df4736e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149834#discussion_r765813567
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha512.js b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/lib/fixPkgAddMissingSha512.js
> @@ -46,21 +46,21 @@ async function fixPkgAddMissingSha1(pkg) {
> [...]
> -  const newSha1 = await getSha1(url)
> +  const newSha512 = await getSha512(url)
>  
>    return {
>      ...pkg,
> -    resolved: `${url}#${newSha1}`,
> +    resolved: `${url}#${newSha512}`,
>    }

I am not sure this is supported. At least I have not seen it anywhere.

It would probably be better to use ``integrity: `sha512-${newSha512}` ``
