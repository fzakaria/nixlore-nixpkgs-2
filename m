From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] replay-io: init at 20220516-372662e7c79d-a9c63f38ea9b, replay-node-cli: init at 20220506-096c12cb47eb-a1d05f422dff
Date: Sat, 16 Apr 2022 08:04:17 +0000
Message-ID: <166813.rc851600782@nixpkgs.nixlore.dev>
In-Reply-To: <166813.patch.9668f99fa2d4@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev> <166813.patch.9668f99fa2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813#discussion_r851600782
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      tar xf ''${arr[0]} --strip-components=1
> +      tar xzf ''${arr[1]}
> +
> +      runHook postUnpack
> +    '';
> +    buildInputs = [
> +        autoPatchelfHook
> +        makeWrapper

at least these two actually belong to `nativeBuildInputs`: this attribute is used for each input that's actually used at build-time (e.g. `wrapProgram` from `makeWrapper` is executed while *building* the derivation rather than when running the software inside it).
