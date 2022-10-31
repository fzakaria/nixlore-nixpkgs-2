From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Mon, 31 Oct 2022 20:28:38 +0000
Message-ID: <198093.rc1009842597@nixpkgs.nixlore.dev>
In-Reply-To: <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1009842597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,77 +1,107 @@
> [...]
> +          patchShebangs --build .
> +          sed -e 's#DESTDIR =#DESTDIR = '"$out"'#' -i external/coreneuron/extra/nrnivmodl_core_makefile.in
> +        '';
> +  cmakeFlags = [
> +    ("-DNRN_ENABLE_INTERVIEWS=" + (if useiv then "ON" else "OFF"))
> +    ("-DNRN_ENABLE_MPI=" + (if usempi then "ON" else "OFF"))
> +    ("-DNRN_ENABLE_CORENEURON=" + (if core then "ON" else "OFF"))
> +    ("-DNRN_ENABLE_RX3D=" + (if rx3d then "ON" else "OFF"))

```suggestion
    "-DNRN_ENABLE_INTERVIEWS=${if useiv then "ON" else "OFF"}"
    "-DNRN_ENABLE_MPI=${if usempi then "ON" else "OFF"}"
    "-DNRN_ENABLE_CORENEURON=${if core then "ON" else "OFF"}"
    "-DNRN_ENABLE_RX3D=${if rx3d then "ON" else "OFF"}"
```
