From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/activation-script: add option to diff system on user activation
Date: Tue, 03 Jan 2023 19:49:55 +0000
Message-ID: <208902.rc1060906162@nixpkgs.nixlore.dev>
In-Reply-To: <208902.rc1060844851@nixpkgs.nixlore.dev>
References: <208902@nixpkgs.nixlore.dev> <208902.rc1060844851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208902#discussion_r1060906162
X-GitHub-Login: infinisil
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

I do not like pollution of the activation script phases. The point of the activation script is to activate a system derivation as atomically as possible. Too many phases are not good because they hurt atomicity (if a phase fails, there's nothing that rolls back previous phases unless you activate a previous generation), so they should be kept as small and atomic as possible. Dependencies between phases exist because certain things need to be set up before others, it's not really intended to be used by end users. In fact I think we already have too many builtin activation phases, a lot of them could be done using systemd units instead (with their obvious advantages).

While I can't see a critical issue with just a `diff` in an activation phase, I don't think the right place for it being written in Perl is a good justification for not putting it there. I'd be totally on board with rewriting `switch-to-configuration.pl` in e.g. Python btw.
