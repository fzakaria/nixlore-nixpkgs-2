From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceInputCompletionHook: init
Date: Thu, 19 Nov 2020 22:50:49 +0000
Message-ID: <104225.rc527256925@nixpkgs.nixlore.dev>
In-Reply-To: <104225.rc526710866@nixpkgs.nixlore.dev>
References: <104225@nixpkgs.nixlore.dev> <104225.rc526710866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104225#discussion_r527256925
X-GitHub-Login: jonringer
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

Yea, I'm thinking of closing this in favor of #103501 . Made this PR before I was aware of it's existence
