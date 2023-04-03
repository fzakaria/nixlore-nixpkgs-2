From: "ralismark" <ralismark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ansible-core includes ansible collections
Date: Mon, 03 Apr 2023 06:57:49 +0000
Message-ID: <188279.c1493780643@nixpkgs.nixlore.dev>
In-Reply-To: <188279@nixpkgs.nixlore.dev>
References: <188279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188279#issuecomment-1493780643
X-GitHub-Login: ralismark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[ansible/core.nix](https://github.com/NixOS/nixpkgs/blob/b50b1cce7a7900d1721850f61c506823e64173d6/pkgs/development/python-modules/ansible/core.nix#L47-L48) has this:
```
  propagatedBuildInputs = [
    # depend on ansible instead of the other way around
    ansible
```
which I'm guessing makes the full `ansible` available when running ansible-galaxy, bringing in all the collections as well. Getting rid of that dependency causes ansible-galaxy to output this:

```
$ ansible-galaxy collection list 
usage: ansible-galaxy [-h] [--version] [-v] TYPE ...

Perform various Role and Collection related operations.

positional arguments:
  TYPE
    collection   Manage an Ansible Galaxy collection.
    role         Manage an Ansible Galaxy role.

options:
  --version      show program's version number, config file location, configured module
                 search path, module location, executable location and exit
  -h, --help     show this help message and exit
  -v, --verbose  Causes Ansible to print more debug messages. Adding multiple -v will
                 increase the verbosity, the builtin plugins currently evaluate up to
                 -vvvvvv. A reasonable level to start is -vvv, connection debugging might
                 require -vvvv.
ERROR! - None of the provided paths were usable. Please specify a valid path with --collections-path
```

Though, from a shell with `ansible`, ansible-core's ansible-galaxy doesn't find any collections.

PR https://github.com/NixOS/nixpkgs/pull/166447 seems relevant -- it got rid of the `ansible-collections` package, I'm not really sure why it did that, but `ansible-core` depended on `ansible-collections` before that as well.
