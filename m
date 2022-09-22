From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 9.1.2 -> 10.2.0
Date: Thu, 22 Sep 2022 11:20:37 +0000
Message-ID: <190152.rc977529582@nixpkgs.nixlore.dev>
In-Reply-To: <190152.patch.7c8106b82b4b@nixpkgs.nixlore.dev>
References: <190152@nixpkgs.nixlore.dev> <190152.patch.7c8106b82b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190152#discussion_r977529582
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -97,35 +80,29 @@ buildGoModule rec {
> [...]
> -      cp -r ${rustDeps}/. .
> -    '';
> +  preBuild = ''
> +    mkdir -p build
> +    echo "making webassets"
> +    cp -r ${webassets}/* webassets/
> +    make lib/web/build/webassets
> +  '' + lib.optionals withRdpClient ''

I have a suspicion that this works by accident due to `lib.optionals` not doing any type checks

https://github.com/NixOS/nixpkgs/blob/55eb08677944821cb5b992e906c0cbecbe027bcc/lib/lists.nix#L267-L271

However, seems like it will fail when `withRdpClient == false`, because in that case you're trying to `string + list`.

`lib.optionalString` should be the way to go here.
