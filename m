From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: Upstream basic worker support from `dali99/nixos-matrix-modules`
Date: Tue, 11 Jul 2023 19:54:00 +0000
Message-ID: <242026.rc1260213474@nixpkgs.nixlore.dev>
In-Reply-To: <242026.rc1259474857@nixpkgs.nixlore.dev>
References: <242026@nixpkgs.nixlore.dev> <242026.rc1259474857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242026#discussion_r1260213474
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/synapse-workers.nix b/nixos/tests/matrix/synapse-workers.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +        services.matrix-synapse = {
> +          enable = true;
> +          settings = {
> +            enable_registration = true;
> +            enable_registration_without_verification = true;
> +
> +            federation_sender_instances = [ "federation_sender" ];

No, you don't use `worker_app = federation_sender`, you use `generic_worker`, so there's no way to know which `generic_worker`s are federation_senders. That kind of thing is exactly what I was talking about coming in the later PR
