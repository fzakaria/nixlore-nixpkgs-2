From: "elvetemedve" <elvetemedve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jackett: add Systemd sandboxing configuration
Date: Fri, 03 Feb 2023 18:52:35 +0000
Message-ID: <211096.rc1096157441@nixpkgs.nixlore.dev>
In-Reply-To: <211096.rc1071326529@nixpkgs.nixlore.dev>
References: <211096@nixpkgs.nixlore.dev> <211096.rc1071326529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211096#discussion_r1096157441
X-GitHub-Login: elvetemedve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jackett.nix b/nixos/modules/services/misc/jackett.nix
> @@ -60,6 +60,56 @@ in
> [...]
>          Restart = "on-failure";
> +        
> +        # Sandboxing
> +        CapabilityBoundingSet = [
> +          "CAP_NET_BIND_SERVICE"
> +        ];
> +        ExecPaths = [
> +          "${builtins.storeDir}"

I have discovered that Linux prevents loading shared libraries from filesystems which are mounted with the `noexec` option (Essentially that's what `NoExecPaths` does). That's the reason for the error above. It means all directories of `*.so` files must be added to the `ExecPaths` option.
To test this out, I added all directories listed by
`nix-store --query --requisites /nix/store/mdwnvjcbq8hl8chw09f5r80havrq0039-jackett-0.20.2782`
Now the Jackett service runs as expected.

So, I see two ways going forward:

1. Allow execution from the whole Nix store (current version)
2. Fetch all the runtime dependencies of Jackett and add those paths to `ExecPaths` (Unfortunately it's beyond my expertise).
