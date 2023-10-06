From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.71.0 -> 0.72.0
Date: Fri, 06 Oct 2023 08:32:36 +0000
Message-ID: <259252.rc1348413242@nixpkgs.nixlore.dev>
In-Reply-To: <259252.rc1348272430@nixpkgs.nixlore.dev>
References: <259252@nixpkgs.nixlore.dev> <259252.rc1348272430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259252#discussion_r1348413242
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
> @@ -11,25 +11,31 @@
> [...]
>    configurePhase = ''
>      export HOME=$(mktemp -d)/yarn_home
> +
> +    substituteInPlace server/migrations/20230815063834-migrate-emoji-in-document-title.js \
> +      --replace "node " "${nodejs}/bin/node "
> +
> +    substituteInPlace server/migrations/20230827234031-migrate-emoji-in-revision-title.js \
> +      --replace "node " "${nodejs}/bin/node "

I believe that their approach is better indeed. I will close my PR
