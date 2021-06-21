From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Mon, 21 Jun 2021 11:33:23 +0000
Message-ID: <111616.rc655298215@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#discussion_r655298215
X-GitHub-Login: SuperSandro2000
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

Maybe add a comment here?
