From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Tue, 30 Nov 2021 16:37:23 +0000
Message-ID: <147986.rc759461342@nixpkgs.nixlore.dev>
In-Reply-To: <147986.patch.f6c57619358d@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev> <147986.patch.f6c57619358d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#discussion_r759461342
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -130,7 +140,10 @@ buildStdenv.mkDerivation ({
>    inherit src unpackPhase meta;
>  
>    patches = [
> -  ] ++
> +  ] ++ lib.optional ((lib.versionAtLeast version "94") && buildStdenv.hostPlatform.isRiscV) (fetchpatch {

This patch is rather big, but I guess that's ok. Could it be applied unconditionally? Is it (being) upstreamed and do you have a link?
(Just some questions, but always applying is generally preferred if possible.)
