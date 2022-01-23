From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel_5: init at 5.0.0
Date: Sun, 23 Jan 2022 12:02:28 +0000
Message-ID: <156110.rc790266837@nixpkgs.nixlore.dev>
In-Reply-To: <156110.patch.ed55d1f607dd@nixpkgs.nixlore.dev>
References: <156110@nixpkgs.nixlore.dev> <156110.patch.ed55d1f607dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156110#discussion_r790266837
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
> @@ -0,0 +1,646 @@
> [...]
> +          --replace /bin/true ${coreutils}/bin/true
> +      done
> +
> +      grep -rlZ /bin/ tools/python | while IFS="" read -r -d "" path; do
> +        substituteInPlace "$path" \
> +          --replace "/usr/bin/env python2" ${python27}/bin/python \
> +          --replace "/usr/bin/env python3" ${python3}/bin/python \
> +          --replace /usr/bin/env ${coreutils}/bin/env

```suggestion
          --replace /usr/bin/env ${coreutils}/bin/env
```
trailing space
