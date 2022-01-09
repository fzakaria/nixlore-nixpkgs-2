From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptoolsCheckHook: deprecate
Date: Sun, 09 Jan 2022 08:34:03 +0000
Message-ID: <124002.rc780750310@nixpkgs.nixlore.dev>
In-Reply-To: <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
References: <124002@nixpkgs.nixlore.dev> <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124002#discussion_r780750310
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
> @@ -50,25 +50,25 @@ function pytestCheckPhase() {
>        args+=" --ignore=\"$path\""
>      done
>      args+=" ${pytestFlagsArray[@]}"
> -    eval "@pythonCheckInterpreter@ $args"
> +
> +    PYTHONPATH_TMP="@prefixPythonPath@:$PYTHONPATH:@pytest@"
> +
> +    PYTHONPATH=$PYTHONPATH_TMP eval "@pythonCheckInterpreter@ $args"

I think some quoting is best done here (though I'm far from a shell expert).
