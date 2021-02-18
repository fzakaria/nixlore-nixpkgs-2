From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 18 Feb 2021 17:22:40 +0000
Message-ID: <109561.c781505461@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-781505461
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really. I think a preStart script would work just fine.

> On 18 Feb 2021, at 16:52, Michael Lingelbach <notifications@github.com> wrote:
>
> ﻿
> @mjlbach commented on this pull request.
>
> In nixos/modules/services/misc/matrix-dendrite.nix:
>
> > +        serviceConfig = {
> +          Type = "oneshot";
> +          DynamicUser = true;
> +          StateDirectory = "matrix-dendrite";
> +          WorkingDirectory = workingDir;
> +          RemainAfterExit = true;
> +          ExecStart = lib.strings.concatStringsSep " " ([
> +            "${pkgs.matrix-dendrite}/bin/generate-keys"
> +          ] ++ lib.optionals cfg.generatePrivateKey [
> +            "--private-key ${cfg.settings.global.private_key}"
> +          ] ++ lib.optionals cfg.generateTls [
> +            "--tls-cert ${cfg.tlsCert}"
> +            "--tls-key ${cfg.tlsKey}"
> +          ]);
> Is it worth having the one-shot service for the private-key at that point?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or unsubscribe.
