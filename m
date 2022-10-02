From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwimap: fix build on darwin
Date: Sun, 02 Oct 2022 20:13:57 +0000
Message-ID: <194109.rc985290419@nixpkgs.nixlore.dev>
In-Reply-To: <194109.patch.28fd333c1dcb@nixpkgs.nixlore.dev>
References: <194109@nixpkgs.nixlore.dev> <194109.patch.28fd333c1dcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194109#discussion_r985290419
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/uwimap/default.nix b/pkgs/tools/networking/uwimap/default.nix
> @@ -47,7 +48,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://www.washington.edu/imap/";
>      description = "UW IMAP toolkit - IMAP-supporting software developed by the UW";
>      license = lib.licenses.asl20;

Should probably use `meta = with lib; {` above so that we dont have to specify `lib` twice here.
