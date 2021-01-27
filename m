From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Wed, 27 Jan 2021 17:31:45 +0000
Message-ID: <110784.rc565499172@nixpkgs.nixlore.dev>
In-Reply-To: <110784.patch.95f96de78ed4@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev> <110784.patch.95f96de78ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#discussion_r565499172
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -69,6 +69,69 @@ in
> [...]
> +            mv $NEW_KEYS /root/.ssh/authorized_keys
> +            chmod 600 /root/.ssh/authorized_keys
> +            rm -f $KEY_PUB
> +        else
> +            echo "Downloading http://metadata.google.internal/computeMetadata/v1/project/attributes/sshKeys failed."
> +            false
> +        fi
> +        rm -f $AUTH_KEYS

not needed if we use `PrivateTmp=yes`.
