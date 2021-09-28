From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [For Testing purposes only]
Date: Tue, 28 Sep 2021 14:06:16 +0000
Message-ID: <139514.rc717614865@nixpkgs.nixlore.dev>
In-Reply-To: <139514.rc717568445@nixpkgs.nixlore.dev>
References: <139514@nixpkgs.nixlore.dev> <139514.rc717568445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139514#discussion_r717614865
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -409,15 +410,14 @@ findInputs() {
>      # The current package's host and target offset together
>      # provide a <=-preserving homomorphism from the relative
>      # offsets to current offset
> -    local -i mapOffsetResult
>      function mapOffset() {
>          local -r inputOffset="$1"
> +        local -n outputOffset="$2"

So before the change the code defines a variable in the outer scope, assigns to that, and then copies the result into another variable.
I remove the outer scope variable completely and use a named reference to assign to the target variable directly.
I think it makes the intent clearer since it removes one layer of indirection. Let me know if you feel strongly against it.
