From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: 5.4.2 -> 5.5.2
Date: Sat, 29 Jan 2022 23:55:28 +0000
Message-ID: <156291.rc795105876@nixpkgs.nixlore.dev>
In-Reply-To: <156291.patch.eedda294251b@nixpkgs.nixlore.dev>
References: <156291@nixpkgs.nixlore.dev> <156291.patch.eedda294251b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156291#discussion_r795105876
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
> @@ -36,12 +36,15 @@
> [...]
> -  version = "5.4.2";
> +  version = "5.5.2";
> +  yamsVersion = "4.0.2";
>  
> -  # These dependency versions can be found in utils/update_checkout/update-checkout-config.json.
> -  swiftArgumentParserVersion = "0.3.0";
> -  yamsVersion = "3.0.1";
> -  swiftFormatVersion = "0.50400.0";

I agree with @dtzWill and think that we really should keep these in a single place. The proposed changes create some inconsistency in how we are treating vendored dependency repos. Yams is still a separate variable but others are no longer? I think they should all be kept as separate variables and that we should add a `swiftCryptoVersion` variable here as well. The quick comparison to [the dependency version JSON]( https://github.com/apple/swift/blob/4c45f525dc315a618868caae7d976d95359700a4/utils/update_checkout/update-checkout-config.json#L62-L84) is handy, and the comment should remain too. I'm guessing you used that JSON in the Swift repo to verify dependency versions, so we should leave that as a guidepost to others and future versions of ourselves.
