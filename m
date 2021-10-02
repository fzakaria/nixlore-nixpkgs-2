From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable tests
Date: Sat, 02 Oct 2021 23:09:26 +0000
Message-ID: <140317.rc720740088@nixpkgs.nixlore.dev>
In-Reply-To: <140317.patch.85c63a515d21@nixpkgs.nixlore.dev>
References: <140317@nixpkgs.nixlore.dev> <140317.patch.85c63a515d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140317#discussion_r720740088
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

```suggestion
      substituteInPlace $f --replace '/bin' "${coreutils}/bin"
```
