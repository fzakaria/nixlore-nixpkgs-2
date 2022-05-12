From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openssh: Add sntrup761x25519-sha512 kexAlgo
Date: Thu, 12 May 2022 19:15:17 +0000
Message-ID: <172393.rc871727289@nixpkgs.nixlore.dev>
In-Reply-To: <172393.rc871710537@nixpkgs.nixlore.dev>
References: <172393@nixpkgs.nixlore.dev> <172393.rc871710537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172393#discussion_r871727289
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -301,7 +302,7 @@ in
>            Allowed key exchange algorithms
>            </para>
>            <para>
> -          Defaults to recommended settings from both
> +          Uses the lower bound recommended in both
>            <link xlink:href="https://stribika.github.io/2015/01/04/secure-secure-shell.html" />
>            and
>            <link xlink:href="https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67" />

Yeah, because neither of them has been updated in years. Lower bound to me means that we build on these links, so we exclude older/problematic things, but continue allowing new things.
