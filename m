From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterbird: 102.8.0-bb30 -> 102.12.0-bb37
Date: Tue, 04 Jul 2023 22:13:38 +0000
Message-ID: <241560.rc1252385615@nixpkgs.nixlore.dev>
In-Reply-To: <241560.patch.a79e78905d88@nixpkgs.nixlore.dev>
References: <241560@nixpkgs.nixlore.dev> <241560.patch.a79e78905d88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241560#discussion_r1252385615
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/betterbird/default.nix b/pkgs/applications/networking/mailreaders/betterbird/default.nix
> @@ -9,54 +9,60 @@
> [...]
>    pname = "betterbird";
> -  version = "102.8.0";
> +  inherit version;
>  
>    applicationName = "Betterbird";
>    binaryName = "betterbird";
> -  inherit (thunderbird-unwrapped) application extraPatches;
> +  inherit (thunderbird-unwrapped) application; # extraPatches # uncomment when nixpkgs thunderbird matches latest betterbird release again

That is the case.

```
nix-repl> thunderbird-unwrapped.version
"102.12.0"
