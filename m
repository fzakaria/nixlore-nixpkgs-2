From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Tue, 19 Oct 2021 14:19:12 +0000
Message-ID: <124556.rc731918899@nixpkgs.nixlore.dev>
In-Reply-To: <124556.rc731839190@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev> <124556.rc731839190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#discussion_r731918899
X-GitHub-Login: roberth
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

Let's keep it simple. If symlinks need to be followed, the build script can take care of that.
