From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Thu, 06 Apr 2023 22:01:25 +0000
Message-ID: <189099.rc1160291812@nixpkgs.nixlore.dev>
In-Reply-To: <189099.rc1160227620@nixpkgs.nixlore.dev>
References: <189099@nixpkgs.nixlore.dev> <189099.rc1160227620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099#discussion_r1160291812
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/dconf.nix b/lib/dconf.nix
> @@ -0,0 +1,15 @@
> [...]
> +  };
> +
> +  mkTuple = _elements: {
> +    inherit _elements;
> +
> +    _type = types.tuple;
> +  };
> +}

This incomplete implementation of GVariant type system. Ideally, we would have a full implementation like [home-manager has](https://github.com/nix-community/home-manager/blob/ec06f419af79207b33d797064dfb3fc9dbe1df4a/modules/lib/gvariant.nix) and having it separately is nicer for using it in different context, including tests.
