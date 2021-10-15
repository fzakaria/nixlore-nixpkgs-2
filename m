From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] lib/meta: add getLicenseFromSpdxId function
Date: Fri, 15 Oct 2021 15:15:11 +0000
Message-ID: <141221.rc729911250@nixpkgs.nixlore.dev>
In-Reply-To: <141221.rc727293272@nixpkgs.nixlore.dev>
References: <141221@nixpkgs.nixlore.dev> <141221.rc727293272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141221#discussion_r729911250
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -99,4 +99,33 @@ rec {
> [...]
> +       => { shortName = "UNKNOWN"; }
> +       lib.getLicenseFromSpdxId "MY LICENSE"
> +       => { shortName = "MY LICENSE"; }
> +
> +     TODO: support expression syntax (OR, AND, etc)
> +  */
> +  getLicenseFromSpdxId = licstr:
> +    if licstr == "UNLICENSED" then

The `"UNLICENSED"` ID is Node-specific projects specifying a general unfree license, while the standardized ID `Unlicense` means the *Unlicense* license.
