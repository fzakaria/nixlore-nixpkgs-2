From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Mon, 11 Sep 2023 19:45:07 +0000
Message-ID: <241973.rc1321999179@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1321990494@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1321990494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1321999179
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -784,64 +988,123 @@ in {
> [...]
> +            name = "matrix-synapse-worker-${name}";
> +            value = lib.mkMerge [
> +              baseServiceConfig
> +              {
> +                description = "Synapse Matrix worker ${name}";
> +                # make sure the main process starts first for potential database migrations
> +                after = [ "matrix-synapse.service" ];
> +                serviceConfig = {

Can you give me some instructions to reproduce the underlying issue? Because I cannot reproduce this at all.

Example 1 (`systemctl restart matrix-synapse.target`):

```
Sep 11 19:39:33 soost systemd[1]: Stopping Synapse Matrix worker worker0...
Sep 11 19:39:33 soost systemd[1]: Stopping Synapse Matrix worker worker1...
Sep 11 19:39:33 soost systemd[1]: Stopping Synapse Matrix worker worker2...
Sep 11 19:39:33 soost systemd[1]: matrix-synapse-worker-worker1.service: Deactivated successfully.
Sep 11 19:39:33 soost systemd[1]: Stopped Synapse Matrix worker worker1.
Sep 11 19:39:33 soost systemd[1]: matrix-synapse-worker-worker1.service: Consumed 14min 23.993s CPU time, read 281.0K from disk, written 0B to disk, received 47.5M IP traffic, sent 101.7M IP traffic.
Sep 11 19:39:33 soost systemd[1]: matrix-synapse-worker-worker2.service: Deactivated successfully.
Sep 11 19:39:33 soost systemd[1]: Stopped Synapse Matrix worker worker2.
Sep 11 19:39:33 soost systemd[1]: matrix-synapse-worker-worker2.service: Consumed 13min 42.896s CPU time, read 785.5K from disk, written 0B to disk, received 46.9M IP traffic, sent 94.6M IP traffic.
Sep 11 19:39:33 soost systemd[1]: matrix-synapse-worker-worker0.service: Deactivated successfully.
Sep 11 19:39:33 soost systemd[1]: Stopped Synapse Matrix worker worker0.
Sep 11 19:39:33 soost systemd[1]: matrix-synapse-worker-worker0.service: Consumed 26min 15.411s CPU time, read 3.3M from disk, written 0B to disk, received 354.3M IP traffic, sent 165.7M IP traffic.
Sep 11 19:39:33 soost systemd[1]: Stopping Synapse Matrix homeserver...
Sep 11 19:39:33 soost systemd[1]: matrix-synapse.service: Deactivated successfully.
Sep 11 19:39:33 soost systemd[1]: Stopped Synapse Matrix homeserver.
Sep 11 19:39:33 soost systemd[1]: matrix-synapse.service: Consumed 45min 50.242s CPU time, read 78.9M from disk, written 0B to disk, received 153.6M IP traffic, sent 343.5M IP traffic.
Sep 11 19:39:33 soost systemd[1]: Starting Synapse Matrix homeserver...
Sep 11 19:39:44 soost systemd[1]: Started Synapse Matrix homeserver.
Sep 11 19:39:44 soost systemd[1]: Starting Synapse Matrix worker worker0...
Sep 11 19:39:44 soost systemd[1]: Starting Synapse Matrix worker worker1...
Sep 11 19:39:44 soost systemd[1]: Starting Synapse Matrix worker worker2...
Sep 11 19:39:49 soost systemd[1]: Started Synapse Matrix worker worker1.
Sep 11 19:39:50 soost systemd[1]: Started Synapse Matrix worker worker0.
Sep 11 19:39:50 soost systemd[1]: Started Synapse Matrix worker worker2.
```

Everything starts up properly most notably the workers start up in parallel (notice `Starting` vs `Started` _after_ synapse itself).

Same for the case where I restart all services individually:

```
Sep 11 19:42:10 soost systemd[1]: Stopping Synapse Matrix homeserver...
Sep 11 19:42:10 soost systemd[1]: Stopping Synapse Matrix worker worker0...
Sep 11 19:42:10 soost systemd[1]: Stopping Synapse Matrix worker worker1...
Sep 11 19:42:10 soost systemd[1]: Stopping Synapse Matrix worker worker2...
Sep 11 19:42:10 soost systemd[1]: matrix-synapse-worker-worker0.service: Deactivated successfully.
Sep 11 19:42:10 soost systemd[1]: Stopped Synapse Matrix worker worker0.
Sep 11 19:42:10 soost systemd[1]: matrix-synapse-worker-worker0.service: Consumed 8.753s CPU time, received 573.3K IP traffic, sent 353.0K IP traffic.
Sep 11 19:42:11 soost systemd[1]: matrix-synapse-worker-worker1.service: Deactivated successfully.
Sep 11 19:42:11 soost systemd[1]: Stopped Synapse Matrix worker worker1.
Sep 11 19:42:11 soost systemd[1]: matrix-synapse-worker-worker1.service: Consumed 9.644s CPU time, received 328.4K IP traffic, sent 400.9K IP traffic.
Sep 11 19:42:11 soost systemd[1]: matrix-synapse-worker-worker2.service: Deactivated successfully.
Sep 11 19:42:11 soost systemd[1]: Stopped Synapse Matrix worker worker2.
Sep 11 19:42:11 soost systemd[1]: matrix-synapse-worker-worker2.service: Consumed 9.393s CPU time, received 308.8K IP traffic, sent 361.6K IP traffic.
Sep 11 19:42:11 soost systemd[1]: matrix-synapse.service: Deactivated successfully.
Sep 11 19:42:11 soost systemd[1]: Stopped Synapse Matrix homeserver.
Sep 11 19:42:11 soost systemd[1]: matrix-synapse.service: Consumed 30.249s CPU time, received 985.8K IP traffic, sent 1.1M IP traffic.
Sep 11 19:42:11 soost systemd[1]: Starting Synapse Matrix homeserver...
Sep 11 19:42:19 soost systemd[1]: Started Synapse Matrix homeserver.
Sep 11 19:42:19 soost systemd[1]: Starting Synapse Matrix worker worker0...
Sep 11 19:42:19 soost systemd[1]: Starting Synapse Matrix worker worker1...
Sep 11 19:42:19 soost systemd[1]: Starting Synapse Matrix worker worker2...
Sep 11 19:42:25 soost systemd[1]: Started Synapse Matrix worker worker0.
Sep 11 19:42:26 soost systemd[1]: Started Synapse Matrix worker worker2.
Sep 11 19:42:26 soost systemd[1]: Started Synapse Matrix worker worker1.
```
