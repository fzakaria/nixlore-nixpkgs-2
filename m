From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 03 Apr 2021 00:26:51 +0000
Message-ID: <112477.rc606530913@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc606373085@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc606373085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r606530913
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,109 @@
> [...]
> +  '';
> +
> +  fixupPhase = ''
> +    runHook preFixup
> +    # windows file
> +    # does not exist in special cases, i.e. elixir-ls
> +    if [ -e "$out/bin/${pname}" ]; then
> +      rm -f "$out/bin/${pname}.bat"

It can be absent, that was the purpose of the comment.
The original intent of the comment was to separate it in two
- one detailing why we are removing this. the `windows file` part
- one detailing why there is an if. the `can be absent in special cases`

That being said, I don't the `-f` is necessary.
I'm happy to take suggestions if you see a better way to explain the above 2 intents.
