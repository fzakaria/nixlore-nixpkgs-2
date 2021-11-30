From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: fix cross compilation
Date: Tue, 30 Nov 2021 16:44:54 +0000
Message-ID: <147986.rc759468462@nixpkgs.nixlore.dev>
In-Reply-To: <147986.rc759461342@nixpkgs.nixlore.dev>
References: <147986@nixpkgs.nixlore.dev> <147986.rc759461342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147986#discussion_r759468462
X-GitHub-Login: NickCao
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

It could be applied unconditionally, but I think it's not worth the trouble for dealing with possible regressions. The upstream issue is here: https://bugzilla.mozilla.org/show_bug.cgi?id=1717203
