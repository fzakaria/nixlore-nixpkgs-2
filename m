From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Thu, 06 Jul 2023 23:15:34 +0000
Message-ID: <221318.c1624421142@nixpkgs.nixlore.dev>
In-Reply-To: <221318@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#issuecomment-1624421142
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least the LDAP and mjolnir plugins are failing to build now:
>
> ```
> python3.10-matrix-synapse-ldap3> Check whether the following modules can be imported: ldap_auth_provider
> python3.10-matrix-synapse-ldap3> Traceback (most recent call last):
> python3.10-matrix-synapse-ldap3>   File "<string>", line 1, in <module>
> python3.10-matrix-synapse-ldap3>   File "<string>", line 1, in <lambda>
> python3.10-matrix-synapse-ldap3>   File "/nix/store/lwzzgbnj41d657lpxczk6l5f7d5zcnj1-python3-3.10.11/lib/python3.10/importlib/__init__.py", line 126, in import_module
> python3.10-matrix-synapse-ldap3>     return _bootstrap._gcd_import(name[level:], package, level)
> python3.10-matrix-synapse-ldap3>   File "<frozen importlib._bootstrap>", line 1050, in _gcd_import
> python3.10-matrix-synapse-ldap3>   File "<frozen importlib._bootstrap>", line 1027, in _find_and_load
> python3.10-matrix-synapse-ldap3>   File "<frozen importlib._bootstrap>", line 1006, in _find_and_load_unlocked
> python3.10-matrix-synapse-ldap3>   File "<frozen importlib._bootstrap>", line 688, in _load_unlocked
> python3.10-matrix-synapse-ldap3>   File "<frozen importlib._bootstrap_external>", line 883, in exec_module
> python3.10-matrix-synapse-ldap3>   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
> python3.10-matrix-synapse-ldap3>   File "/nix/store/rz4cm4rig1n1l2y04ipwk2bns080a2ky-python3.10-matrix-synapse-ldap3-0.2.2/lib/python3.10/site-packages/ldap_auth_provider.py", line 23, in <module>
> python3.10-matrix-synapse-ldap3>     import synapse
> python3.10-matrix-synapse-ldap3> ModuleNotFoundError: No module named 'synapse'
> error: build of '/nix/store/5rfj8wbvn74qlxgrfd9sysap7n6sjy3z-python3.10-matrix-synapse-ldap3-0.2.2.drv' on 'ssh-ng://builder-ng' failed: builder for '/nix/store/5rfj8wbvn74qlxgrfd9sysap7n6sjy3z-python3.10-matrix-synapse-ldap3-0.2.2.drv' failed with exit code 1
> ```
Fixed by passing the unwrapped package.
