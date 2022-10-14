From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fix eval error
Date: Fri, 14 Oct 2022 17:27:23 +0000
Message-ID: <195976.rc995980889@nixpkgs.nixlore.dev>
In-Reply-To: <195976.patch.66764bb0284e@nixpkgs.nixlore.dev>
References: <195976@nixpkgs.nixlore.dev> <195976.patch.66764bb0284e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195976#discussion_r995980889
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -469,7 +469,7 @@ stdenv.mkDerivation {
>      ''
>  
>      # TODO: categorize these and figure out a better place for them
> -    + optionalString hostPlatform.isCygwin ''
> +    + optionalString (hostPlatform.isCygwin || (hostPlatform.isx86_32 && hostPlatform.useLLVM or false)) ''

Please leave a comment explaining why i686 + LLVM requires disabling PIC
