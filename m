From: "leftshift" <leftshift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql: allow granting roles in `ensurePermissions`
Date: Fri, 02 Dec 2022 22:37:35 +0000
Message-ID: <204189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204189
X-GitHub-Login: leftshift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Currently, the postgresql module allows ensuring the presence of users through `services.postgresql.ensureUsers.*` and making sure a user has certain permissions through `*.ensurePermissions`.

However, this only supports granting permissions in the pattern `GRANT ${perm} ON ${obj} TO ${user}`.

Postgres also allows granting roles to users through the syntax `GRANT ${role} TO ${user}`.

This is especially useful when using the fairly recent [builtin roles](https://www.postgresql.org/docs/15/predefined-roles.html), which can for example be used to give a user for monitoring appropriate limited permissions.


### Implementation ideas
The cleanest way I can think of doing this is adding `services.postgresql.ensureUsers.*.ensureRoles` as a list of strings. All role names specified will then be granted in a similar way as already happens for the permissions.

I'd be up for trying to submit a PR for this change myself, but it'd be my first time contributing to nix, so I'm happy about feedback.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204189
