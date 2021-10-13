From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Wed, 13 Oct 2021 20:26:32 +0000
Message-ID: <139472.rc728421356@nixpkgs.nixlore.dev>
In-Reply-To: <139472.rc720813248@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev> <139472.rc720813248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#discussion_r728421356
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/signald.nix b/nixos/modules/services/misc/signald.nix
> @@ -0,0 +1,102 @@
> [...]
> +    enable = mkEnableOption ''
> +      start the signald service with the socket at
> +      /run/signald/signald.sock
> +    '';
> +
> +    user = mkOption {
> +      type = types.str;
> +      default = defaultUser;

Thanks for taking a look, the `JoinsNamespaceOf` option to share the private `/tmp` looks nice. I’ll change my config to use that (for the record, this is not part of this PR).

Does your config allow mautrix-signal to remove attachments that it fetched from signald’s folder?
It’s only running as the `signald` group and as the umask of signald is 0027, it should not have write permissions to the attachments folder.

In the config in this PR, the signald starts with an empty, temporary root directory and only has access to mounted folders. So, even if it’s running as the same user as mautrix-signal, it does not have access to mautrix-signal’s files, because the directory is not mounted.
mautrix-signal has full access to signald’s files (when running as the same user and mounting signald’s StateDirectory into mautrix-signal’s service), but it needs that, so I don’t see a way around that.
If you don’t want that, the mautrix-signal config from your comment should still work fine (and be secure) with this PR.
