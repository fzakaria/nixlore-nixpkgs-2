From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `lib.updateManyAttrsByPath`
Date: Tue, 23 Nov 2021 01:47:28 +0000
Message-ID: <147077.rc754755012@nixpkgs.nixlore.dev>
In-Reply-To: <147077.patch.1ad7812c4ac0@nixpkgs.nixlore.dev>
References: <147077@nixpkgs.nixlore.dev> <147077.patch.1ad7812c4ac0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147077#discussion_r754755012
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -226,6 +226,31 @@ rec {
> [...]
> +  #      if index == alen then false
> +  #      else if lib.elemAt a index == lib.elemAt b index then compareElements (index + 1)
> +  #      else lib.elemAt a index < lib.elemAt b index;
> +  #  in
> +  #  if alen == lib.length b then compareElements 0
> +  #  else alen < lib.length b;
> +
> +  lexicalLessThan =

See also https://github.com/NixOS/nix/pull/5631, which makes lists comparable in Nix directly
