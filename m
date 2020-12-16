From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/users-groups: createHome: Ensure HOME permissions, fix description
Date: Wed, 16 Dec 2020 02:41:22 +0000
Message-ID: <106995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106995
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm forwarding this patch that I received via email:
```
commit 8833983f261c6afa0361465f31c4dbc39c45b386
Author: Klemens Nanni <klemens@posteo.de>
Date:   Sun Nov 22 23:42:02 2020 +0100

    nixos/users-groups: createHome: Ensure HOME permissions, fix description

    configuration.nix(1) states

        users.extraUsers.<name>.createHome
            [...] If [...] the home directory already exists but is not
            owned by the user, directory owner and group will be changed to
            match the user.

    i.e. ownership would change only if the user mismatched;  the code
    however ignores the owner, it is sufficient to enable `createHome`:

        if ($u->{createHome}) {
            make_path($u->{home}, { mode => 0700 }) if ! -e $u->{home};
            chown $u->{uid}, $u->{gid}, $u->{home};
        }

    Furthermore, permissions are ignored on already existing directories and
    therefore may allow others to read private data eventually.

    Given that createHome already acts as switch to not only create but
    effectively own the home directory, manage permissions in the same
    manner to ensure the intended default and cover all primary attributes.

    Avoid yet another configuration option to have administrators make a
    clear and simple choice between securely managing home directories
    and optionally defering management to own code (taking care of custom
    location, ownership, mode, extended attributes, etc.).

    While here, simplify and thereby fix misleading documentation.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/106995
base-commit: 5d5e970ce04933576957dfbf99cb7d4c1802c60d
