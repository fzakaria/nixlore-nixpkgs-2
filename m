From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quake: init 0.3.0
Date: Tue, 28 Dec 2021 10:02:29 +0000
Message-ID: <152339.rc775825762@nixpkgs.nixlore.dev>
In-Reply-To: <152339.patch.4a578ce6595a@nixpkgs.nixlore.dev>
References: <152339@nixpkgs.nixlore.dev> <152339.patch.4a578ce6595a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152339#discussion_r775825762
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1915,6 +1915,8 @@ with pkgs;
>  
>    passExtensions = recurseIntoAttrs pass.extensions;
>  
> +  inherd-quake = callPackage ../applications/misc/inherd-quake { };

We commonly put this in top-level.

```suggestion
  inherd-quake = callPackage ../applications/misc/inherd-quake {
    inherit (darwin.apple_sdk.frameworks) CoreServices Security;
  };
```
