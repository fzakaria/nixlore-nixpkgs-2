From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable tests
Date: Sun, 03 Oct 2021 02:28:03 +0000
Message-ID: <140317.rc720756810@nixpkgs.nixlore.dev>
In-Reply-To: <140317.rc720740088@nixpkgs.nixlore.dev>
References: <140317@nixpkgs.nixlore.dev> <140317.rc720740088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140317#discussion_r720756810
X-GitHub-Login: SuperSandro2000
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

What you are doing right now is hacky and not really fixing the issue. Why not remove /bin/ then altogether and rely on PATH?
