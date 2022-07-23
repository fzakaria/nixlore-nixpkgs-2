From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: add update script
Date: Sat, 23 Jul 2022 08:57:03 +0000
Message-ID: <182128.rc928099169@nixpkgs.nixlore.dev>
In-Reply-To: <182128.patch.e18919219332@nixpkgs.nixlore.dev>
References: <182128@nixpkgs.nixlore.dev> <182128.patch.e18919219332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182128#discussion_r928099169
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/update.sh b/pkgs/applications/editors/android-studio/update.sh
> @@ -0,0 +1,70 @@
> [...]
> +    local channel="$2"
> +    [[ "$channel" = "stable" ]] && channel="release" # Our naming convention is different
> +    local result="$(echo "$RELEASES_XML" \
> +        | xq -r ".[].item[] | select(.channel == \"${channel^}\") | .${attribute}" \
> +        | sort --version-sort \
> +        | tail -n 1)"
> +
> +    if ! [[ -z "$result" ]]; then

Just leaving this as a suggestion so I can merge it from githubs web UI.
```suggestion
    if [[ -n "$result" ]]; then
```
