From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable tests
Date: Sat, 02 Oct 2021 23:41:06 +0000
Message-ID: <140317.rc720742787@nixpkgs.nixlore.dev>
In-Reply-To: <140317.rc720740088@nixpkgs.nixlore.dev>
References: <140317@nixpkgs.nixlore.dev> <140317.rc720740088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140317#discussion_r720742787
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -100,6 +102,58 @@ stdenv.mkDerivation rec {
> [...]
> +    substituteInPlace regress/test-exec.sh \
> +      --replace \
> +        'cat << EOF > $OBJ/sshd_config' \
> +        $'cat << EOF > $OBJ/sshd_config\n\tPermitUserEnvironment yes'
> +
> +    # some tests want to use files under /bin as example files
> +    for f in regress/sftp-cmds.sh regress/forwarding.sh; do
> +      substituteInPlace $f --replace '/bin' "$(dirname $(type -p ls))"

That binds the package explicitly to coreutils, which is what I was trying not to do.
