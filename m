From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termimage: init at 1.2.1
Date: Tue, 29 Aug 2023 01:48:48 +0000
Message-ID: <251971.rc1308111917@nixpkgs.nixlore.dev>
In-Reply-To: <251971.patch.1e333d29f603@nixpkgs.nixlore.dev>
References: <251971@nixpkgs.nixlore.dev> <251971.patch.1e333d29f603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251971#discussion_r1308111917
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/termimage/default.nix b/pkgs/tools/graphics/termimage/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    hash = "sha256-1FOPe466GqQfiIpsQT9DJn+FupI2vy9b4+7p31ceY6M=";
> +  };
> +
> +  cargoHash = "sha256-Up6wvkZJ4yLrXp/2sEAv5RqGbhLOQPNHO2vEy2Vhy+E=";
> +

Would you mind adding the following to install its manpage?
```nix
  nativeBuildInputs = [ ronn installShellFiles ];

  postInstall = ''
    ronn --roff --organization="termimage developers" termimage.md
    installManPage termimage.1
  '';
```
