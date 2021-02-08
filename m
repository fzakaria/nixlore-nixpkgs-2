From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Mon, 08 Feb 2021 02:41:05 +0000
Message-ID: <109561.rc571750710@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc563367700@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc563367700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r571750710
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

Regarding `sed`, this is a bit obtuse, but maybe something like a `sed` to change `NIXOS_REGISTRATION_SECRET` to `@nixos_registration_secret@` and then a 
```
(substituteAll {
  src = "${configurationYaml}";
  nixos_registration_secret = "${registrationSecret}";
})
```
would do it? I only looked at this for about two minutes so I expect this to be a poor solution, but thought you might benefit from being pointed at `substituteAll` in this case.
