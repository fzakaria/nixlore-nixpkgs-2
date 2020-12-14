From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-copy-id: init at 8.4p1
Date: Mon, 14 Dec 2020 22:15:32 +0000
Message-ID: <105896.rc542860238@nixpkgs.nixlore.dev>
In-Reply-To: <105896@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896#discussion_r542860238
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -100,10 +103,12 @@ stdenv.mkDerivation rec {
> [...]
> -    chmod +x $out/bin/ssh-copy-id
> -    cp contrib/ssh-copy-id.1 $out/share/man/man1/
> +    # Install ssh-copy-id, it's very useful. It's installed into a separate
> +    # output so that macOS users wouldn't have to install the whole copy of ssh.
> +    mkdir -p $ssh_copy_id/bin $man/share/man/man1
> +    cp contrib/ssh-copy-id $ssh_copy_id/bin/
> +    chmod +x $ssh_copy_id/bin/ssh-copy-id
> +    cp contrib/ssh-copy-id.1 $man/share/man/man1/

To avoid breaking things, can you install a symlink in $out as well? This is so that things like `lib.getBin openssh` have all of the outputs. This still allows for users to install ssh_copy_id output.

Something like:

```
$ ln -s $ssh_copy_id/bin/ssh-copy-id $out/bin/ssh-copy-id
```
