From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] trojita: apply patch for CVE-2020-15047
Date: Sat, 11 Jul 2020 11:33:57 +0000
Message-ID: <92890.rc453186068@nixpkgs.nixlore.dev>
In-Reply-To: <92890.patch.5fe4954ffbde@nixpkgs.nixlore.dev>
References: <92890@nixpkgs.nixlore.dev> <92890.patch.5fe4954ffbde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92890#discussion_r453186068
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/trojita/default.nix b/pkgs/applications/networking/mailreaders/trojita/default.nix
> @@ -27,6 +28,13 @@ mkDerivation rec {
>      sha256 = "0xpxq5bzqaa68lkz90wima5q2m0mdcn0rvnigb66lylb4n20mnql";
>    };
>  
> +  patches = [
> +    (fetchpatch {

please also set `name = "CVE-2020-15047.patch";`, so our tooling can understand this fixes the CVE.
