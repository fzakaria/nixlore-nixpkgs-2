From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.5.2 -> 2.8.0
Date: Thu, 21 Apr 2022 19:00:49 +0000
Message-ID: <169618.rc855509096@nixpkgs.nixlore.dev>
In-Reply-To: <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
References: <169618@nixpkgs.nixlore.dev> <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169618#discussion_r855509096
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
> @@ -1,53 +1,40 @@
> [...]
> -      --replace '/var/run' '/run'
> -
> -    runHook postInstall
> -  '';
> -
>    passthru = {
>      updateScript = writeShellScript "update-${pname}" ''
>        export PATH="${lib.makeBinPath [ curl jq common-updater-scripts ]}"

In order to prevent this from going stale, could you also make the update script update all the platforms? You can take a look at https://github.com/NixOS/nixpkgs/blob/187764481b2bb6ce7ee825b497d4c91095622a17/pkgs/applications/editors/sublime/4/common.nix#L133-L138 for inspiration.
