From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDartApplication: init
Date: Fri, 05 May 2023 16:27:11 +0000
Message-ID: <229770.rc1186286435@nixpkgs.nixlore.dev>
In-Reply-To: <229770.rc1186137243@nixpkgs.nixlore.dev>
References: <229770@nixpkgs.nixlore.dev> <229770.rc1186137243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229770#discussion_r1186286435
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-install-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-install-hook.sh
> @@ -0,0 +1,31 @@
> [...]
> +
> +    while IFS=$'\t' read -ra target; do
> +        dest="${target[0]}"
> +        # Wrap with runtime command, if it's defined
> +        if [ -n "$dartRuntimeCommand" ]; then
> +            install -D "$dest" "$out/share/$dest"
> +            install -D /dev/null "$out/$dest"
> +cat > "$out/$dest" <<EOF

Oh wait a second though, a shebang using `runtimeShell` should be added though.
