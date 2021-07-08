From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flann: refactor
Date: Thu, 08 Jul 2021 01:58:38 +0000
Message-ID: <129491.rc665816103@nixpkgs.nixlore.dev>
In-Reply-To: <129491.rc665789587@nixpkgs.nixlore.dev>
References: <129491@nixpkgs.nixlore.dev> <129491.rc665789587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129491#discussion_r665816103
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flann/default.nix b/pkgs/development/libraries/flann/default.nix
> @@ -1,24 +1,58 @@
> [...]
> +, cmake
> +, python ? null
> +, lz4
> +, pkg-config
> +, enablePython ? false
> +}:
> +
> +assert enablePython -> python != null;

Is there guidance on doing or not-doing this? I saw it used in some other packages and just mindlessly copied, eg:

https://github.com/NixOS/nixpkgs/search?q=assert+enablePython
