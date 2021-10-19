From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Tue, 19 Oct 2021 13:25:42 +0000
Message-ID: <124556.rc731863856@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc731839190@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc731839190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r731863856
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
> @@ -1,3 +1,12 @@
> +# Assert that FILE exists and is executable
> +#
> +# assertExecutable FILE
> +assertExecutable() {
> +    local file="$1"
> +    [[ -f "$file" && -x "$file" ]] || \

This assertion is identical to the one in makeWrapper.

On my Linux-machine, I have:
```
lrwxrwxrwx 1 root root     7 May 24 14:50 /usr/bin/python -> python3
lrwxrwxrwx 1 root root     9 May 24 14:50 /usr/bin/python3 -> python3.9
-rwxr-xr-x 1 root root 14168 May 24 14:50 /usr/bin/python3.9
```

Wrapping `/usr/bin/python` (symlink) seems to work fine on my machine, and passes the assertion.

Is there a reason we might want to disallow wrapping symlinks?
