From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mastodon: using different processes for sidekiq queues to increase scaling ?
Date: Fri, 18 Nov 2022 19:59:36 +0000
Message-ID: <201800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201800
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On https://docs.joinmastodon.org/admin/scaling/, one of the advices to scale Mastodon is the following:

```
The way Sidekiq works with queues, it first checks for tasks from the first queue, and
if there are none, checks the next queue. This means, if the first queue is overfilled,
the other queues will lag behind.

As a solution, it is possible to start different Sidekiq processes for the queues to ensure
truly parallel execution, by e.g. creating multiple systemd services for Sidekiq with different
arguments.
```

It would be nice in the mastodon nixos module if there was a setting allowing to enable this behaviour.

Tagging the maintainers @erictapen, @happy-river, @izorkin and @ghuntley

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201800
