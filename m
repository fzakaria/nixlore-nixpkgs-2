From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Sun, 10 Sep 2023 18:31:32 +0000
Message-ID: <241973.rc1320842599@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1320740906@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1320740906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1320842599
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -154,7 +197,108 @@ in {
> [...]
> +          description = lib.mdDoc ''
> +            The type of the listener, usually http.
> +          '';
> +        };
> +
> +        tls = mkOption {
> +          type = types.bool;
> +          default = true;

> If workers are enabled, you have to terminate TLS at a reverse proxy anyway, so it'd probably make sense to default it to false anyway including for the main process. What do you think?

Correct. However, I think another common way to deploy is to actually expose port 8448 publicly (for federation in non-worker context) which needs to speak TLS then. Anyways, I don't really want to change the default for the main process's listener, I'm afraid that this might be too easy to miss on upgrade.

I agree however, there's no reason to do TLS for workers, so this default needs to change. I.e.

```nix
let
  listenerType = workerContext: types.submodule {
    options.tls = mkOption {
      default = !workerContext;
      /* ... */
    };
  };
in
```

and then `listenerType true` for `worker_listeners.type` and `listenerType false` for `listeners.type`.
