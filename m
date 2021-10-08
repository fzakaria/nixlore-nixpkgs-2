From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: minor improvements to implement worker-support
Date: Fri, 08 Oct 2021 15:08:16 +0000
Message-ID: <140979.rc725093927@nixpkgs.nixlore.dev>
In-Reply-To: <140979.rc725037867@nixpkgs.nixlore.dev>
References: <140979@nixpkgs.nixlore.dev> <140979.rc725037867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140979#discussion_r725093927
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/0002-Expose-generic-worker-as-binary-under-NixOS.patch b/pkgs/servers/matrix-synapse/0002-Expose-generic-worker-as-binary-under-NixOS.patch
> @@ -0,0 +1,43 @@
> [...]
> ++++ b/setup.py
> +@@ -135,7 +135,8 @@ setup(
> +     python_requires="~=3.6",
> +     entry_points={
> +         'console_scripts': [
> +-            'homeserver = synapse.app.homeserver:main'
> ++            'homeserver = synapse.app.homeserver:main',
> ++            'worker = synapse.app.generic_worker:main'

Actually, this doesn't seem needed: each of these workers uses `generic_worker:start` and this function decides what to do based on the name of the worker app.
