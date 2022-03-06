From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.licenses: add SPDX license exceptions identifiers
Date: Sun, 06 Mar 2022 23:30:34 +0000
Message-ID: <163077.rc820304481@nixpkgs.nixlore.dev>
In-Reply-To: <163077.patch.e35b16fd4e86@nixpkgs.nixlore.dev>
References: <163077@nixpkgs.nixlore.dev> <163077.patch.e35b16fd4e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163077#discussion_r820304481
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -899,8 +870,178 @@ in mkLicense lset) ({
> [...]
> +  };
> +
> +  gpl3-linking-exception = {
> +    spdxId = "GPL-3.0-linking-exception"; # Applies to GPL-3.0
> +    fullName = "GPL-3.0 Linking Exception";
> +  };
> +
> +  gpl3-linking-source-exception = {

I'm not sure if we want to go with dashes or lowerCamelCase.
We already had `llvm-exception` in licenses.nix and I followed that, but the licenses themselves mostly use camel case.
I can rework this PR if need be.

For longer names like this one it would become `gpl3LinkingSourceException`.
Not sure that's more readable than `gpl3-linking-source-exception`.
