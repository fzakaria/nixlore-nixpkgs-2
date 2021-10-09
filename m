From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: minor improvements to implement worker-support
Date: Sat, 09 Oct 2021 12:50:56 +0000
Message-ID: <140979.rc725483973@nixpkgs.nixlore.dev>
In-Reply-To: <140979.rc725037867@nixpkgs.nixlore.dev>
References: <140979@nixpkgs.nixlore.dev> <140979.rc725037867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140979#discussion_r725483973
X-GitHub-Login: sumnerevans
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

I see, everything is just a generic worker under the hood. Cool!
