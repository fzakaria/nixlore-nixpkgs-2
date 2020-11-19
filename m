From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceInputCompletionHook: init
Date: Thu, 19 Nov 2020 09:25:47 +0000
Message-ID: <104225.rc526710866@nixpkgs.nixlore.dev>
In-Reply-To: <104225.patch.409a3b39e94e@nixpkgs.nixlore.dev>
References: <104225@nixpkgs.nixlore.dev> <104225.patch.409a3b39e94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104225#discussion_r526710866
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/hooks/sourceInputCompletionHook/source-input-completion-hook.sh b/pkgs/shells/hooks/sourceInputCompletionHook/source-input-completion-hook.sh
> @@ -0,0 +1,40 @@
> [...]
> +    esac
> +
> +    declare -A inputsSourced
> +    for input in $nativeBuildInputs $buildInputs $propagatedNativeBuildInputs $propagatedBuildInputs; do
> +        local completionDir=$input/$completionPath
> +        if [ -d $completionDir ]; then
> +            for script in $(@findutils@/bin/find $completionDir -type f); do
> +                . $script

Bash completions should be loaded lazily. This can be achieved with `XDG_DATA_DIRS` via #103501 or if that's too radical, a shell hook.
