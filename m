From: "myme" <myme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at version 41.7.0.19440
Date: Fri, 06 Aug 2021 11:45:32 +0000
Message-ID: <129851.rc684170820@nixpkgs.nixlore.dev>
In-Reply-To: <129851.rc674431377@nixpkgs.nixlore.dev>
References: <129851@nixpkgs.nixlore.dev> <129851.rc674431377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129851#discussion_r684170820
X-GitHub-Login: myme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    mkdir -p "$out"
> +    cp -r opt "$out"
> +    mkdir "$out/bin"
> +    ln -s "$out/opt/Webex/bin/${binaryName}" "$out/bin/${pname}"
> +    mkdir "$out/share"
> +    ln -s "${desktopItem}/share/applications" $out/share/
> +    mkdir -p "$out/share/icons/hicolor/scalable/apps"
> +    cp ${./webex.svg} "$out/share/icons/hicolor/scalable/apps/webex.svg"

Yes. The icon will be embedded in the `.deb` in upcoming releases. I think this PR should wait for a few changes to trickle into the stable version of the client.
