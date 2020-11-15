From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flatbuffers: init at 1.12.0
Date: Sun, 15 Nov 2020 22:26:57 +0000
Message-ID: <103554.rc523823224@nixpkgs.nixlore.dev>
In-Reply-To: <103554.patch.871287052704@nixpkgs.nixlore.dev>
References: <103554@nixpkgs.nixlore.dev> <103554.patch.871287052704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103554#discussion_r523823224
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flatbuffers/default.nix b/pkgs/development/python-modules/flatbuffers/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pythonImportsCheck = [ "flatbuffers" ];
> +
> +  meta = {
> +    description = "Python runtime library for use with the Flatbuffers serialization format";
> +    homepage = flatbuf.meta.homepage;
> +    license = flatbuf.meta.license;
> +    maintainers = with stdenv.lib.maintainers; [ wulfsta ];
> +  };

personal preference
```suggestion
  meta = flatbuffers.meta // {
    description = "Python runtime library for use with the Flatbuffers serialization format";
    maintainers = with stdenv.lib.maintainers; [ wulfsta ];
  };
```
