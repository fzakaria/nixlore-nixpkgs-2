From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: init at 2021-06-22-409efe02 (jpeg-xl reference implementation)
Date: Mon, 09 Nov 2020 02:43:59 +0000
Message-ID: <103160.rc519524854@nixpkgs.nixlore.dev>
In-Reply-To: <103160.rc519484564@nixpkgs.nixlore.dev>
References: <103160@nixpkgs.nixlore.dev> <103160.rc519484564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160#discussion_r519524854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jpeg-xl/default.nix b/pkgs/development/libraries/jpeg-xl/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # Temporary workaround for https://gitlab.com/wg1/jpeg-xl/-/issues/57
> +    url = "https://gitlab.com/nh21/jpeg-xl";
> +    # url = "https://gitlab.com/wg1/jpeg-xl";
> +    rev = "8f2e08572e686b8016e1efac0a5eb5bc7fca1b81";
> +    sha256 = "0i58vr1jmawma4jck3v2ym76adksknj8jasnxvfj96zs2q5y025i";
> +    # There are various submodules in `third_party/`.
> +    fetchSubmodules = true;
> +    # The `CMakeLists.txt` errors on absence of `.git` directories.

If I remember this correctly ``.git`` is most of the time stripped because it can be really large and is not  really deterministic and the version is patched or passed in via a flag. I think patching the version is better than keeping .git.
