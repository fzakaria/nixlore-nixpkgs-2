From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Tue, 01 Jun 2021 14:42:17 +0000
Message-ID: <119856.rc643168534@nixpkgs.nixlore.dev>
In-Reply-To: <119856.patch.d944fb4a19bc@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev> <119856.patch.d944fb4a19bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#discussion_r643168534
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-image.nix b/nixos/modules/virtualisation/oci-image.nix
> @@ -0,0 +1,49 @@
> [...]
> +            echo "Downloading authorized keys from Instance Metadata Service v2"
> +            curl -s -S -L \
> +              -H "Authorization: Bearer Oracle" \
> +              -o /root/.ssh/authorized_keys \
> +              http://169.254.169.254/opc/v2/instance/metadata/ssh_authorized_keys
> +            chmod 600 /root/.ssh/authorized_keys
> +          fi
> +        '';

```suggestion
      script = ''
        mkdir -m 0700 -p /root/.ssh
        if [ -f /root/.ssh/authorized_keys ]; then
          echo "Authorized keys have already been downloaded"
        else
          echo "Downloading authorized keys from Instance Metadata Service v2"
          curl -s -S -L \
            -H "Authorization: Bearer Oracle" \
            -o /root/.ssh/authorized_keys \
            http://169.254.169.254/opc/v2/instance/metadata/ssh_authorized_keys
          chmod 600 /root/.ssh/authorized_keys
        fi
      '';
```

the chmod should probably retry a couple of times.
