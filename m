From: "ralfbiedert" <ralfbiedert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman oci-containers won't start on ZFS
Date: Wed, 10 Nov 2021 21:07:54 +0000
Message-ID: <145261.c965746524@nixpkgs.nixlore.dev>
In-Reply-To: <145261@nixpkgs.nixlore.dev>
References: <145261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145261#issuecomment-965746524
X-GitHub-Login: ralfbiedert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the answer! The config you posted indeed helped me to start most podman containers, but the experience was very brittle:

- Containers randomly failed to start, in my case leaving behind some ~30 mounted `ssd/root/15dc1ab3520486eaaf3d17f84a56297334c09c0bc2b600748e0cbe84b5558f8f` partitions I had to manually unmount and delete
- The `user` setting seemingly governed podman's `-u`, which I wasn't aware existed before. This was particularly confusing since starting containers as user `2005` on my system worked, but the same container would fail when invoked with `user: "2005"';`
- Also, I'd argue, I shouldn't have to configure any `containers.storage.settings.storage` or `podman.extraPackages` setting as my `hardware-configuration.nix` already contained `fileSystems."/".fsType = "zfs";`, so it knows it's needed. 

After a few hours of fighting I ultimately gave up and reverted back to Docker.
