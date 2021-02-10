From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Wed, 10 Feb 2021 20:18:55 +0000
Message-ID: <109561.rc574048373@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc563367700@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc563367700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r574048373
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,171 @@
> [...]
> +        };
> +        options.client_api = {
> +          registration_disabled = lib.mkOption {
> +            type = lib.types.bool;
> +            default = true;
> +            description = ''
> +              Whether to disable user registration to the server
> +              without the shared secret.

I guess the only way to use that function would be to write up a `start-dendrite.nix` that overwrites the `shellHook` of `mkShell` and then:
```
...
settings.client_api.registration_shared_secret = "@nixos_registration_secret@";
...
script = ''
  nix-shell /path/to/start-dendrite.nix
''
...
```
Not sure that would be the best solution for this, but it was interesting to think about. Using nix might also be a problem in the case that the key gets written to the store.
