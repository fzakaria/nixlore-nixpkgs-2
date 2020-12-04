From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickfix: init at 1.15.1
Date: Fri, 04 Dec 2020 05:24:05 +0000
Message-ID: <105843.rc535844504@nixpkgs.nixlore.dev>
In-Reply-To: <105843.patch.d9c217495ce0@nixpkgs.nixlore.dev>
References: <105843@nixpkgs.nixlore.dev> <105843.patch.d9c217495ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105843#discussion_r535844504
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quickfix/default.nix b/pkgs/development/libraries/quickfix/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  # This patch is from https://github.com/quickfix/quickfix/commit/a46708090444826c5f46a5dbf2ba4b069b413c58
> +  # which fixes all files in src, but not in UnitTests++
> +  patches = [ ./cpp17-fix-a46708.patch ];
> +
> +  meta = with stdenv.lib; {
> +    description = "QuickFIX C++ Fix Engine Library";
> +    homepage = "http://www.quickfixengine.org";
> +    license = stdenv.lib.licenses.free; # similar to BSD 4-clause

```suggestion
    license = licenses.free; # similar to BSD 4-clause
```

You don't need to specify `stdenv.lib` as it is already pulled in at a block level via `with stdenv.lib`
