From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add: lib.foldlAttrs
Date: Thu, 02 Mar 2023 11:50:54 +0000
Message-ID: <218776.rc1122978538@nixpkgs.nixlore.dev>
In-Reply-To: <218776.patch.15a8d05ba592@nixpkgs.nixlore.dev>
References: <218776@nixpkgs.nixlore.dev> <218776.patch.15a8d05ba592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218776#discussion_r1122978538
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -333,6 +333,40 @@ rec {
> [...]
> +    Attention:
> +      There is a completely different function
> +      'lib.foldAttrs'
> +      which has a very similiar name, but is very different.
> +
> +    Example:
> +      foldlAttrs
> +        ({ sum, names }: name: value: {

pattern matching on acc might be confusing. For first time readers ?
So should i write example:
```
(acc: name: value: {
sum = acc.sum + value
names = acc.names ++ [name];
}
```
