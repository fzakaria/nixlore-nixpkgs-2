From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-22.11] citrix_workspace: 22.12.0 -> 23.02.0
Date: Wed, 22 Feb 2023 13:19:41 +0000
Message-ID: <217686.rc1114310240@nixpkgs.nixlore.dev>
In-Reply-To: <217686.patch.52ed3e021d55@nixpkgs.nixlore.dev>
References: <217686@nixpkgs.nixlore.dev> <217686.patch.52ed3e021d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217686#discussion_r1114310240
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
> @@ -209,6 +209,9 @@ stdenv.mkDerivation rec {
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      platforms = platforms.linux;
>      maintainers = with maintainers; [ pmenke michaeladler ];
> +    knownVulnerabilities = lib.optionals (lib.versionOlder version "23.02") [
> +      "CVE-2023-24486"

Would be best to additionally give the user running into this some reading material to judge the situation themselves e.g., the advisory url.
