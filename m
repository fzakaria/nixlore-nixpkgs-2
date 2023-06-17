From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Sat, 17 Jun 2023 14:30:56 +0000
Message-ID: <135789.c1595775131@nixpkgs.nixlore.dev>
In-Reply-To: <135789@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#issuecomment-1595775131
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lucasew can you help me with this (and maybe future visitors) how can i set the source? i have the following:
> 
> ```
> let ciscoPacketTracer8new = pkgs.ciscoPacketTracer8.overrideAttrs (old: {
>     src = fetchurl {
>         url = "https://archive.org/download/cisco-packet-tracer-820-ubuntu-64bit/CiscoPacketTracer_820_Ubuntu_64bit.deb";
>         sha256 = "1b19885d59f6130ee55414fb02e211a1773460689db38bfd1ac7f0d45117ed16";
>     };
> });
> in {
>     services.ciscoPacketTracer8.package = ciscoPacketTracer8new;
> }
> ```
> 
> but i get `error: undefined variable 'fetchurl'

`pkgs.fetchurl` or `builtins.fetchurl`

BTW this `services.ciscoPacketTracer8` doesn't exist. You can install globally using the option `environment.systemPackages`

And if any more questions, I think it's better to move to a new issue. The reviewers of this PR are getting notifications when someone post stuff here.
