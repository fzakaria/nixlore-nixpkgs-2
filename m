From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: use version info from tlpdb instead of hardcoding
Date: Sun, 18 Dec 2022 21:19:43 +0000
Message-ID: <206763.rc1051667675@nixpkgs.nixlore.dev>
In-Reply-To: <206763@nixpkgs.nixlore.dev>
References: <206763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206763#discussion_r1051667675
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tlVersion.nix b/pkgs/tools/typesetting/tex/texlive/tlVersion.nix
> @@ -0,0 +1,15 @@
> +{
> +  year = "2021";

First mistake: texlive year and snapshot year are not the same thing. So a better approach is to have attributes mirrors, bin, tlpdb, where bin and tlpdb have their own year/month/day.
