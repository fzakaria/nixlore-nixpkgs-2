From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/meta: add getLicenseFromSpdxId function (resumed)
Date: Wed, 01 Dec 2021 09:45:19 +0000
Message-ID: <141856.rc760014403@nixpkgs.nixlore.dev>
In-Reply-To: <141856.rc758543226@nixpkgs.nixlore.dev>
References: <141856@nixpkgs.nixlore.dev> <141856.rc758543226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141856#discussion_r760014403
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -99,4 +99,27 @@ rec {
> [...]
> +
> +     Example:
> +       lib.getLicenseFromSpdxId "MIT" == lib.licenses.mit
> +       => true
> +       lib.getLicenseFromSpdxId "mIt" == lib.licenses.mit
> +       => true
> +       lib.getLicenseFromSpdxId "MY LICENSE"
> +       => { shortName = "MY LICENSE"; }

Updated to make it warn for no matching SPDX ID.
Considering that the main use case of this function is to parse the license information from `package.json` or similar configuration files, there need to be a fallback in case the string doesn't match a known SPDX ID.
