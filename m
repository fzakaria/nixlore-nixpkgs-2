From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Tue, 01 Nov 2022 15:11:37 +0000
Message-ID: <198093.rc1010547917@nixpkgs.nixlore.dev>
In-Reply-To: <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1010547917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,94 +1,105 @@
> [...]
> +
> +    license = licenses.bsd3;
> +
> +    homepage = "http://www.neuron.yale.edu/neuron";
> +
> +    maintainers = with maintainers; [ adev davidcromp ];
> +
> +    platforms = platforms.all;

```suggestion
    description = "Simulation environment for empirically-based simulations of neurons and networks of neurons";
    longDescription = ''
      NEURON is a simulation environment for developing and exercising models of
      neurons and networks of neurons. It is particularly well-suited to problems where
      cable properties of cells play an important role, possibly including extracellular
      potential close to the membrane), and where cell membrane properties are complex,
      involving many ion-specific channels, ion accumulation, and second messengers
    '';
    sourceProvenance = with sourceTypes; [ fromSource ];
    license = licenses.bsd3;
    homepage = "http://www.neuron.yale.edu/neuron";
    maintainers = with maintainers; [ adev davidcromp ];
    platforms = platforms.all;
```
meta is a bit of an exception and we condense it always.
