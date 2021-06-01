From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Tue, 01 Jun 2021 14:54:57 +0000
Message-ID: <121606.rc643182324@nixpkgs.nixlore.dev>
In-Reply-To: <121606.rc642372292@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev> <121606.rc642372292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#discussion_r643182324
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
> @@ -8,22 +8,36 @@
> [...]
>  , qiskit-ignis
>  , qiskit-terra
> +  # Optional inputs
> +, withOptionalPackages ? false
> +, qiskit-finance ? null
> +, qiskit-machine-learning ? null
> +, qiskit-nature ? null
> +, qiskit-optimization ? null

These packages (-finance, -ml, -nature, -optimization) aren't in nixpkgs yet, though they are available in my NUR https://github.com/drewrisinger/nur-packages. I was trying to leave them out of this PR to make it easier to review, and add them in later. I can remove the optional packages for now if you prefer.
