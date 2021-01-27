From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Wed, 27 Jan 2021 17:29:07 +0000
Message-ID: <110784.rc565497278@nixpkgs.nixlore.dev>
In-Reply-To: <110784.patch.95f96de78ed4@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev> <110784.patch.95f96de78ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#discussion_r565497278
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -69,6 +69,69 @@ in
> [...]
> +      in ''
> +        # When dealing with cryptographic keys, we want to keep things private.
> +        umask 077
> +        mkdir -m 0700 -p /root/.ssh
> +
> +        echo "Obtaining SSH keys..."
> +        AUTH_KEYS=$(${mktemp})
> +        ${wget} -O $AUTH_KEYS http://metadata.google.internal/computeMetadata/v1/instance/attributes/sshKeys

Just to confirm, this is not shown in `http://metadata.google.internal/computeMetadata/v1/oslogin/users?username=root`, but a separate list?
