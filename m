From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable tests
Date: Sun, 03 Oct 2021 10:07:22 +0000
Message-ID: <140317.rc720803741@nixpkgs.nixlore.dev>
In-Reply-To: <140317.rc720740088@nixpkgs.nixlore.dev>
References: <140317@nixpkgs.nixlore.dev> <140317.rc720740088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140317#discussion_r720803741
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

If you read the context of where it's used, you'd see that it _is_ really fixing the issue and relying on `PATH` wouldn't cut it.
