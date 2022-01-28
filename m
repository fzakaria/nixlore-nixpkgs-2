From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: make work on darwin
Date: Fri, 28 Jan 2022 13:22:30 +0000
Message-ID: <157134.rc794498296@nixpkgs.nixlore.dev>
In-Reply-To: <157134.patch.ed19d04161b1@nixpkgs.nixlore.dev>
References: <157134@nixpkgs.nixlore.dev> <157134.patch.ed19d04161b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157134#discussion_r794498296
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -44,6 +44,14 @@ buildGoModule rec {
> [...]
>    ];
>  
> +  patches = [
> +    # Temporary fix for darwin.  This works because the wrapper correctly sets the
> +    # path.  When 4.0.0 is released, this goes away and the wrapper should set
> +    # $CONTAINERS_HELPER_BINARY_DIR instead:
> +    # https://github.com/containers/podman/blob/main/vendor/github.com/containers/common/pkg/config/config.go#L1171
> +    ./0001-Look-for-gvproxy-in-PATH.patch

I don't want to add this patch with `4.0.0` being released soon as it will complicate the update, we can deal with darwin after we've completed the upgrade.
