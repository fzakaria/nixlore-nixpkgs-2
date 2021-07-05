From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: enable login and fix journal logging
Date: Mon, 05 Jul 2021 04:02:17 +0000
Message-ID: <115615.rc663624042@nixpkgs.nixlore.dev>
In-Reply-To: <115615.patch.b5f94c5cf924@nixpkgs.nixlore.dev>
References: <115615@nixpkgs.nixlore.dev> <115615.patch.b5f94c5cf924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115615#discussion_r663624042
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -223,6 +247,13 @@ let
>  
>      preStart = ''
>        ${cfg.backend} rm -f ${name} || true
> +      ${optionalString (container.login.username != null && container.login.passwordFile != null) ''
> +        cat ${container.login.passwordFile} | \
> +          ${cfg.backend} login \
> +            ${if container.login.registry != null then container.login.registry else ""} \

What registry `podman login` defaults to will depend on what is set in `registries.conf`.

We could require `container.login.registry` for the podman backend but it's probably simpler to just require that all three `container.login` fields are always set.
```suggestion
      ${optionalString (container.login.username != null && container.login.passwordFile != null && container.login.registry != null) ''
        cat ${container.login.passwordFile} | \
          ${cfg.backend} login \
            ${container.login.registry} \
```
