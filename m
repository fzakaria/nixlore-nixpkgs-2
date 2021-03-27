From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 27 Mar 2021 15:03:01 +0000
Message-ID: <112477.rc602729586@nixpkgs.nixlore.dev>
In-Reply-To: <112477.rc602702880@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.rc602702880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r602729586
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -0,0 +1,92 @@
> [...]
> +    runHook preInstall
> +
> +    mix release --no-deps-check --path "$out"
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''

I gave a little more thoughts to the suggested patch.
In principle I'm not against it. After thinking about it some more, even if they change the ROOT_DIR variable, then the patch would just end up not doing anything. So we don't have to worry about breaking mixRelease on a new elixir version.

I have one last concern. I tried adding the script in the fixup phase. I verified that it was doing it's job. However if I combine this with 
`  disallowedReferences = [ erlang ];`
I end up having a failure. Wasn't the purpose of the script to remove a dependency to erlang in the final derivation? Maybe I did something wrong. Let me know if I missed something.
