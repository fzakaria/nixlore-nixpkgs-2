From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Wed, 01 Dec 2021 22:52:18 +0000
Message-ID: <124556.rc760632068@nixpkgs.nixlore.dev>
In-Reply-To: <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.patch.d5e028a441dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r760632068
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -0,0 +1,274 @@
> [...]
> +                main="$main    $cmd"$'\n'
> +                n=$((n + 2))
> +                [ $n -ge "$length" ] && main="$main    #error makeCWrapper: $p takes 2 arguments"$'\n'
> +            ;;
> +            --set-default)
> +                cmd=$(setDefaultEnv "${params[n + 1]}" "${params[n + 2]}")
> +                main="$main    $cmd"$'\n'
> +                uses_stdio=1

another "just an idea": you're invoking the compiler without any warnings turned on, just emitting all of those parts all the time would simplify the logic here and result in no larger of a binary (assuming that the code isn't embedded into the executable anymore, of course)—all the `main` concatenation could go away as well
