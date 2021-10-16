From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modules/nix-daemon: Replace daemon(IO)NiceLevel options
Date: Sat, 16 Oct 2021 20:15:40 +0000
Message-ID: <138741.rc730308695@nixpkgs.nixlore.dev>
In-Reply-To: <138741.patch.3a92a1a05a24@nixpkgs.nixlore.dev>
References: <138741@nixpkgs.nixlore.dev> <138741.patch.3a92a1a05a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138741#discussion_r730308695
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -175,22 +175,51 @@ in
> [...]
> -        '';
> +          Nix daemon process CPU scheduling policy. This policy propagates to
> +          build processes. other is the default scheduling policy for regular
> +          tasks. The batch policy is similar to other, but optimised for
> +          non-interactive tasks. idle is for extremely low-priority tasks
> +          that should only be run when no other task requires CPU time.
> +
> +          Please not that while using the idle policy may greatly improve

```suggestion
          Please note that while using the idle policy may greatly improve
```
Just came accross a typo.
