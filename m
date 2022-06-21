From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-launcher: init at 1.2.1
Date: Tue, 21 Jun 2022 18:34:12 +0000
Message-ID: <176303.c1162167852@nixpkgs.nixlore.dev>
In-Reply-To: <176303@nixpkgs.nixlore.dev>
References: <176303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176303#issuecomment-1162167852
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works great, but why are you applying a patch? Wouldn't this suffice:
> 
> ```shell
> substituteInPlace src/lib.rs \
>     --replace '/usr/lib/pop-launcher' "$out/share/pop-launcher"
> substituteInPlace plugins/src/scripts/mod.rs \
>     --replace '/usr/lib/pop-launcher' "$out/share/pop-launcher"
> ```
> 
> As far as I know, the DISTRIBUTION constants used, are the locations where pop-launcher expects plugins and scripts within a distribution, and since we use nix as the packagemanager, these should be set to nix specific locations instead, hence `$out/share/pop-launcher`

Hi @Steav005, thanks for testing

I left the DISTRIBUTION constants as is so that the package would still find plugins/scripts installed in those paths. I thought that might be useful on a non-NixOS system or if someone wanted to install additional plugins/scripts using a NixOS module
