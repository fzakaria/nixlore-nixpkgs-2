From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation-script: add option to diff system on user activation
Date: Tue, 03 Jan 2023 19:11:50 +0000
Message-ID: <208902.rc1060879236@nixpkgs.nixlore.dev>
In-Reply-To: <208902.rc1060844851@nixpkgs.nixlore.dev>
References: <208902@nixpkgs.nixlore.dev> <208902.rc1060844851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208902#discussion_r1060879236
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
> @@ -200,6 +206,11 @@ in
>    config = {
>      system.activationScripts.stdio = ""; # obsolete
>  
> +    system.activationScripts.diff = lib.mkIf config.system.showSystemDiffOnRebuild ''
> +      if [[ -e /run/current-system ]]; then

`stc.pl` isn't really that hookable and I think it's better suited in the activation script since people tend to like it more (as they actually understand the language) and don't ask for it to be rewritten in another language all the time.
Probably also good for maintainability (as well as composability since we have this magic snippets thing and I could pretty trivially replace the thing if there's a differ I like more) to keep it here.

Unrelated sidenote: You don't have to add a markdown link to the stc.pl file on GitHub. Linking to switch-to-configuration.pl is a lot faster to find and results in the same file ;)
