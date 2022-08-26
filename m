From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [22.05] Miscellaneous security patches/backports
Date: Fri, 26 Aug 2022 01:41:14 +0000
Message-ID: <187893.rc955569548@nixpkgs.nixlore.dev>
In-Reply-To: <187893.patch.33388dc5112c@nixpkgs.nixlore.dev>
References: <187893@nixpkgs.nixlore.dev> <187893.patch.33388dc5112c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187893#discussion_r955569548
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -26,6 +26,13 @@ buildGoModule rec {
>  
>    vendorSha256 = "sha256-u36oHqIxMD3HRio9A3tUt6FO1DtAcQDiC/O54ByeNyg=";
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/minio/minio/commit/bc72e4226e669d98c8e0f3eccc9297be9251c692.patch";
> +      sha256 = "sha256-420jff2B1eZArUs8NncWX6dQMMTGAfF1nNjzbwo6AUI=";
> +    })

We should set `name` to the CVE ID here.
