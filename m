From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toolbox: init at 0.0.99
Date: Fri, 22 Jan 2021 13:16:47 +0000
Message-ID: <110473.rc562623324@nixpkgs.nixlore.dev>
In-Reply-To: <110473.rc562605940@nixpkgs.nixlore.dev>
References: <110473@nixpkgs.nixlore.dev> <110473.rc562605940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110473#discussion_r562623324
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/toolbox/default.nix b/pkgs/applications/virtualization/toolbox/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    cd ../
> +    mkdir -p $out/man/man1
> +    find ./doc -name '*.md' | while read markdown_path; do
> +      go-md2man \
> +        -in $markdown_path \
> +        -out $out/man/man1/$(basename -s .md $markdown_path)
> +    done
> +  '';

Hmm, when I do that, I get the following error

```
❯ nix build ".#toolbox"
warning: Git tree '/home/mjlbach/Repositories/nix/nixpkgs' is dirty
error: --- Error ---------------------------------------------------------------------------------------------------------------------------------------------------------------- nix
builder for '/nix/store/c2jkc3gs4by287nj42pkl5jgqxhd57w1-toolbox-0.0.99.drv' failed with exit code 1; last 10 log lines:
  github.com/containers/toolbox/cmd
  github.com/containers/toolbox
  Building subPackage ./cmd
  Building subPackage ./pkg/podman
  Building subPackage ./pkg/shell
  Building subPackage ./pkg/utils
  Building subPackage ./pkg/version
  running tests
  installing
  /nix/store/l5gksj4fh6ipwk58aiavn9c69p05lh9y-stdenv-linux/setup: line 81: cd: source: No such file or directory
```
