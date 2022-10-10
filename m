From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bioextalign: init 1.5.1
Date: Mon, 10 Oct 2022 22:47:43 +0000
Message-ID: <186464.rc991685190@nixpkgs.nixlore.dev>
In-Reply-To: <186464.patch.02ff423121c4@nixpkgs.nixlore.dev>
References: <186464@nixpkgs.nixlore.dev> <186464.patch.02ff423121c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186464#discussion_r991685190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-Ext-Align/default.nix b/pkgs/development/perl-modules/Bio-Ext-Align/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "sha256-+0tZ6q3PFem8DWa2vq+njOLmjDvMB0JhD0FGk00lVMA=";
> +  };
> +  patches = [ ./fprintf.patch ];
> +  # Do not install other Bio-ext packages
> +  preConfigure = ''cd Bio/Ext/Align '';
> +  # Disable tests as it requires Bio::Tools::Align which is in a different directory
> +  buildPhase = "make";
> +  meta = {

```suggestion
  };

  patches = [ ./fprintf.patch ];

  # Do not install other Bio-ext packages
  preConfigure = ''
    cd Bio/Ext/Align
  '';

  # Disable tests as it requires Bio::Tools::Align which is in a different directory
  buildPhase = "make";

  meta = {
```
