From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: put packages in a different scope
Date: Sat, 15 Jul 2023 20:01:57 +0000
Message-ID: <243679.rc1264549303@nixpkgs.nixlore.dev>
In-Reply-To: <243679@nixpkgs.nixlore.dev>
References: <243679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243679#discussion_r1264549303
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/pidgin-packages.nix b/pkgs/top-level/pidgin-packages.nix
> @@ -0,0 +1,70 @@
> [...]
> +, texlive
> +, config
> +}:
> +
> +lib.makeScope newScope (self:
> +  let callPackage = self.callPackage;
> +  in {
> +    inherit callPackage;

```suggestion
```

no need to inherit callPackage, It's always in the scope https://github.com/NixOS/nixpkgs/blob/5daba3aa35e8264613298e517b87c0d49e4e70c7/lib/customisation.nix#L268-L278
