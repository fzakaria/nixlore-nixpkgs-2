From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restream: init at 1.1
Date: Tue, 04 May 2021 08:32:12 +0000
Message-ID: <120596.rc625601505@nixpkgs.nixlore.dev>
In-Reply-To: <120596.patch.dba7cdf3c691@nixpkgs.nixlore.dev>
References: <120596@nixpkgs.nixlore.dev> <120596.patch.dba7cdf3c691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120596#discussion_r625601505
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/restream/default.nix b/pkgs/applications/misc/remarkable/restream/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    install -D ${src}/restream.arm.static $out/libexec/restream.arm.static
> +    install -D ${src}/reStream.sh $out/bin/restream
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/restream" --suffix PATH ":" "${lib.makeBinPath [ ffmpeg-full lz4 openssh ]}"

Is there a reason to use `ffmpeg-full` here?
