From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] substudy: init at 0.6.10
Date: Sun, 23 Jun 2024 18:01:39 +0000
Message-ID: <256309.rc1650154643@nixpkgs.nixlore.dev>
In-Reply-To: <256309.rc1650147487@nixpkgs.nixlore.dev>
References: <256309@nixpkgs.nixlore.dev> <256309.rc1650147487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256309#discussion_r1650154643
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/substudy/package.nix b/pkgs/by-name/su/substudy/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  nativeCheckInputs = [ ffmpeg ];
> +
> +  cargoBuildFlags = [ "-p substudy" ];
> +
> +  preCheck = ''
> +    export HOME=(mktemp -=d)

That's to make sure the [`test_ai_request_static`](https://github.com/emk/subtitles-rs/blob/d11ece81ec2c276e2d78798009f628d565fdb1cf/substudy/src/ai.rs#L175) test has access to the [cache](https://github.com/emk/subtitles-rs/blob/d11ece81ec2c276e2d78798009f628d565fdb1cf/substudy/src/ai.rs#L102) when necessary. While packaging the program, I found this test to be flaky (it will fail sometimes).

No idea what happened with the syntax, though... Probably a couple of typos.
