From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trigger restartIfChanged when group membership changes
Date: Wed, 06 Jan 2021 11:43:27 +0000
Message-ID: <108580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108580
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suppose I have a directory owned by `root:nginx` I’m serving over HTTP with Nginx. I want to also access this directory from another service, but without making it world-readable, so I make a new group <var>foo</var> and make the nginx user a member of it. When I switch to my new configuration, nginx will not be able to access the directory, because new groups are only picked up when the service is restarted.

But we already have the `restartIfChanged` mechanism, so we could also apply that to group changes of the user the service is running as. It looks like we currently just compare the service files, so it might be quite complicated to implement, but we do have all the required information.

I’m not sure how this should interact with `reloadIfChanged`, because a reload isn’t enough to pick up new groups. We’d have to decide whether to restart those services, or just leave them alone without the new groups.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108580
