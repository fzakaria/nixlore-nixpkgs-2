From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: init at 4107
Date: Sun, 23 May 2021 11:20:36 +0000
Message-ID: <124057.rc637529957@nixpkgs.nixlore.dev>
In-Reply-To: <124057.rc637452652@nixpkgs.nixlore.dev>
References: <124057@nixpkgs.nixlore.dev> <124057.rc637452652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124057#discussion_r637529957
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -0,0 +1,148 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    dontWrapGApps = true; # non-standard location, need to wrap the executables manually
> +
> +    postFixup = ''
> +      sed -i 's#/usr/bin/pkexec#pkexec\x00\x00\x00\x00\x00\x00\x00\x00\x00#g' "$out/${primaryBinary}"

> If it still tries to use `/usr/bin/pkexec`, the sed call did not work for some reason.

@jtojnar That's not what I mean, I meant to say:

* The `sed` call itself works, but it does not make `pkexec` work, because Sublime `stat()`s it before it opens it. And `stat("pkexec")` returns `No such file or directory` because a file `pkexec` does not exist in whatever directory the user started Sublime from.
* If I _remove_ the `sed` call and bring back the `libredirect` approach that replaces redirects `/usr/bin/pkexec` by a NixOS specific path at runtime, then it still does `stat("/usr/bin/pkexec")` instead of using the redirected path, even though [a `stat()` redirect exists in `libredirect.c`](https://github.com/NixOS/nixpkgs/blob/dfc658fd2e6eee444c2bd7258c3770613b16f3fd/pkgs/build-support/libredirect/libredirect.c#L152).
