From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/synapse: add support for workers, cleanup
Date: Mon, 18 Sep 2023 17:51:02 +0000
Message-ID: <241973.rc1329090081@nixpkgs.nixlore.dev>
In-Reply-To: <241973.rc1321990494@nixpkgs.nixlore.dev>
References: <241973@nixpkgs.nixlore.dev> <241973.rc1321990494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241973#discussion_r1329090081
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

Just deployed 1.92.1 with @999eagle's latest commit applied and it looks good to me:

```
Sep 18 15:48:39 soost systemd[1]: Starting Synapse Matrix homeserver...
Sep 18 15:48:49 soost systemd[1]: Started Synapse Matrix homeserver.
Sep 18 15:48:49 soost systemd[1]: Starting Synapse Matrix worker client-0...
Sep 18 15:48:49 soost systemd[1]: Starting Synapse Matrix worker client-1...
Sep 18 15:48:49 soost systemd[1]: Starting Synapse Matrix worker federation-receiver-0...
Sep 18 15:48:49 soost systemd[1]: Starting Synapse Matrix worker federation-receiver-1...
Sep 18 15:48:49 soost systemd[1]: Starting Synapse Matrix worker federation-sender-0...
Sep 18 15:48:49 soost systemd[1]: Starting Synapse Matrix worker federation-sender-1...
Sep 18 15:48:49 soost systemd[1]: Starting Synapse Matrix worker misc...
Sep 18 15:48:55 soost systemd[1]: Started Synapse Matrix worker federation-sender-1.
Sep 18 15:48:55 soost systemd[1]: Started Synapse Matrix worker client-0.
Sep 18 15:48:55 soost systemd[1]: Started Synapse Matrix worker federation-receiver-0.
Sep 18 15:48:56 soost systemd[1]: Started Synapse Matrix worker federation-sender-0.
Sep 18 15:48:56 soost systemd[1]: Started Synapse Matrix worker misc.
Sep 18 15:48:56 soost systemd[1]: Started Synapse Matrix worker federation-receiver-1.
Sep 18 15:48:56 soost systemd[1]: Started Synapse Matrix worker client-1.
```

This time not only via `systemctl restart`, but with `switch-to-configuration.pl` (i..e an actual deploy).

> I've been running my module with only the requires since last week and it didn't fail with upgrades during that time, for some anecdotal evidence

While I'm not 100% convinced by the explanation about how systemd falls short here, I don't think that matters anymore. We have three confirmations that the current behavior is fine now (and what I'd consider desirable).

Even if this falls short, we have a restart behavior in place that will catch that. The only case would be a database that's so slow to migrate that the start timeout (or in now unlikely cases the restart threshold if the dependency handling actually breaks) gets exceeded. However I think that in such a case it's the job of an administrator to increase the timeouts accordingly. Also, I think that restart=always with a configuration that will never get into the StartLimit Burst (i.e. that systemd gives up on start/restart) is not a good idea since this will break monitoring that relies on the failed state of a service (e.g. prometheus-node-exporter alerts) because the failed state will only be reached for a very short period of time.

All in all, I think we can resolve this now.
