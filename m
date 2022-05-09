From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {teamviewer, pygtk}: set outputs to reduce runtime closure
Date: Mon, 09 May 2022 15:39:41 +0000
Message-ID: <171640.rc868154417@nixpkgs.nixlore.dev>
In-Reply-To: <171640.patch.caa832cbc6a4@nixpkgs.nixlore.dev>
References: <171640@nixpkgs.nixlore.dev> <171640.patch.caa832cbc6a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171640#discussion_r868154417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
> @@ -6,6 +6,7 @@
>  
>  mkDerivation rec {
>    pname = "teamviewer";
> +  outputs = [ "out" "dev" ];

```suggestion
  # teamviewer itself has not development files but the dev output removes propagated other dev outputs from runtime
  outputs = [ "out" "dev" ];
```
