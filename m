From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubo: make the configuration options idempotent
Date: Fri, 02 Dec 2022 12:34:10 +0000
Message-ID: <199731.rc1038100622@nixpkgs.nixlore.dev>
In-Reply-To: <199731.rc1017878502@nixpkgs.nixlore.dev>
References: <199731@nixpkgs.nixlore.dev> <199731.rc1017878502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199731#discussion_r1038100622
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -201,7 +201,7 @@ Available as [services.patroni](options.html#opt-services.patroni.enable).
>  - PHP 7.4 is no longer supported due to upstream not supporting this
>    version for the entire lifecycle of the 22.11 release.
>  
> -- The ipfs package and module were renamed to kubo. The kubo module now uses an RFC42-style `settings` option instead of `extraConfig` and the `gatewayAddress`, `apiAddress` and `swarmAddress` options were renamed. Using the old names will print a warning but still work.
> +- The ipfs package and module were renamed to kubo. The kubo module now uses an RFC42-style `settings` option instead of `extraConfig` and the `gatewayAddress`, `apiAddress` and `swarmAddress` options were renamed. Using the old names will print a warning but still work. The `services.kubo.settings` option is now no longer stateful. If you changed any of the options in `services.kubo.settings` (or `services.ipfs.extraConfig`) in the past and then removed them from your NixOS configuration again, those changes are still in your Kubo configuration file but will now be reset to the default. If you're unsure, you may want to make a backup of your configuration file (probably /var/lib/ipfs/config) and compare after the update.

I had to move this into the the 23.05 release notes anyways.
