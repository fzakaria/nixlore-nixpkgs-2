From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Wed, 30 Jun 2021 09:51:19 +0000
Message-ID: <111616.rc661306162@nixpkgs.nixlore.dev>
In-Reply-To: <111616.rc655298215@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev> <111616.rc655298215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#discussion_r661306162
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -27,6 +28,8 @@ assert !nativeTools ->
>  assert !(nativeLibc && noLibc);
>  assert (noLibc || nativeLibc) == (libc == null);
>  
> +let cc' = if config.inBootstrap or false && cc ? override then cc.override { enableLTO = false; } else cc; in
> +let cc = cc'; in

done.
