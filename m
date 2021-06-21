From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] makeWrapper: Add a test and support for deduplicated vars
Date: Mon, 21 Jun 2021 15:40:27 +0000
Message-ID: <127678.rc655496610@nixpkgs.nixlore.dev>
In-Reply-To: <127678.patch.494d2ddf1472@nixpkgs.nixlore.dev>
References: <127678@nixpkgs.nixlore.dev> <127678.patch.494d2ddf1472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127678#discussion_r655496610
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -61,13 +63,30 @@ makeWrapper() {
> [...]
> +                        echo "shopt -s extglob"
> +                        # This abomination removes all occurences of the value that is to be prepended/appended.
> +                        # We add (or re-add) the value later. This ensures it's always the last or first value.
> +                        # As an example, adding /bin to a colon-separated environment variable would remove:
> +                        # - /bin:*
> +                        # - *:/bin:*
> +                        # - *:/bin
> +                        echo "export $varName=\"\${$varName//?(${separator})$value?(${separator})/}\""

```suggestion
                        echo "export $varName=\"\${$varName//?(${separator@Q})${value@Q}?(${separator@Q})/}\""
```
Solve issue nr. 1.
