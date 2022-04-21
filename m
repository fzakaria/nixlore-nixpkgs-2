From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.5.2 -> 2.8.0
Date: Thu, 21 Apr 2022 20:53:58 +0000
Message-ID: <169618.rc855585909@nixpkgs.nixlore.dev>
In-Reply-To: <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
References: <169618@nixpkgs.nixlore.dev> <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169618#discussion_r855585909
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
> @@ -2,64 +2,101 @@
> [...]
>    passthru = {
>      updateScript = writeShellScript "update-${pname}" ''
>        export PATH="${lib.makeBinPath [ curl jq common-updater-scripts ]}"
> -      update-source-version "$UPDATE_NIX_ATTR_PATH" "$(curl https://blackfire.io/api/v1/releases | jq .cli --raw-output)"
> +      export NEW_VERSION=$(curl -s https://blackfire.io/api/v1/releases | jq .cli --raw-output)
> +
> +      for platform in ${lib.concatStringsSep " " meta.platforms}; do
> +        update-source-version "blackfire" "$NEW_VERSION" "--system=$platform" --ignore-same-hash

You specifically need to clear the version attribute before each update as [done here](https://github.com/NixOS/nixpkgs/blob/187764481b2bb6ce7ee825b497d4c91095622a17/pkgs/applications/editors/sublime/4/common.nix#L134-L136), otherwise successive `update-source-version` will see that version is already up to date and do nothing, in effect, only updatin the first platform.

Also once we do that, we need to add such check ourselves: https://github.com/NixOS/nixpkgs/blob/187764481b2bb6ce7ee825b497d4c91095622a17/pkgs/applications/editors/sublime/4/common.nix#L128-L131
