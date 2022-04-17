From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: add `--add-post-flags arg`
Date: Sun, 17 Apr 2022 10:28:24 +0000
Message-ID: <131170.rc851735516@nixpkgs.nixlore.dev>
In-Reply-To: <131170.patch.8b03b3d652e2@nixpkgs.nixlore.dev>
References: <131170@nixpkgs.nixlore.dev> <131170.patch.8b03b3d652e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131170#discussion_r851735516
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -11,15 +11,16 @@ assertExecutable() {
> [...]
> +# --set             VAR VAL : add VAR with value VAL to the executable’s
> +#                             environment
> +# --set-default     VAR VAL : like --set, but only adds VAR if not already set in
> +#                             the environment
> +# --unset           VAR     : remove VAR from the environment
> +# --run             COMMAND : run command before the executable
> +# --add-flags       FLAGS   : add FLAGS to invocation of executable before the executable; e.g. `FLAGS $@`
> +# --add-post-flags  FLAGS   : add FLAGS behind the argument array passed to the executable; e.g. `$@ FLAGS`

```suggestion
# --add-post-flags  FLAGS   : add FLAGS after the arguments passed to the executable; i.e. $@ FLAGS
```
