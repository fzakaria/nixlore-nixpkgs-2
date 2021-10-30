From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Discussion: give elixir services an easy way to get an iex shell (for debugging)
Date: Sat, 30 Oct 2021 13:48:54 +0000
Message-ID: <143844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143844
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Elixir provides a very convenient way to connect to a release and get a remote shell. It can be used for multiple reasons (debugging, data entry...). I would like to provide consumers of elixir services (pleroma, plausible, and potentially more to come) with a way to connect to the remote running node.

I don't know how to make a systemd service that is interactive and that could potentially provide the same capabilities. Maybe create another service ? However if the first service has `DynamicUser = true;` then the second service is running under a different user name. How can we make an interactive systemd service ? (I don't know).
Another way to proceed would be to make a script that runs with the same environment as the original service. However if the original service uses LoadCredential, then I don't see a way to get those secrets.
The last idea I had was using those systemd services with an `@` in the name. You can potentially pass an argument name. So perhaps `plausible@start.service` would start the release, then `plausible@remote.service` would connect to the remote node. The problem with this approach is that I don't know how to make a service interactive, and I don't know how to define that by default the `plausible@start.service` should start.

I haven't found a way to do this for a service with dynamic user and load credentials. Perhaps somebody has another idea.
I'm leaving this open for discussion.

@nixos/beam could potentially be interested.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143844
