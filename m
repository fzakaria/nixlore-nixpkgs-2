From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devpod: init at 0.4.1
Date: Thu, 26 Oct 2023 15:58:57 +0000
Message-ID: <251858.rc1373403919@nixpkgs.nixlore.dev>
In-Reply-To: <251858.patch.4f2a79293fdc@nixpkgs.nixlore.dev>
References: <251858@nixpkgs.nixlore.dev> <251858.patch.4f2a79293fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251858#discussion_r1373403919
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31288,6 +31288,9 @@ with pkgs;
>  
>    denaro = callPackage ../applications/finance/denaro { };
>  
> +  devpod = (callPackage ../development/tools/devpod { }).cli;
> +  devpod-desktop = (callPackage ../development/tools/devpod { }).desktop;

```suggestion
  inherit (callPackage ../development/tools/devpod { }) devpod devpod-desktop;
```

`cli` needs a rename for a this to work
