From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azurePkgs: ensure azure namespace is specified
Date: Tue, 05 Apr 2022 06:43:16 +0000
Message-ID: <167248.c1088325093@nixpkgs.nixlore.dev>
In-Reply-To: <167248@nixpkgs.nixlore.dev>
References: <167248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167248#issuecomment-1088325093
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also breaks other keyvault commands :(
```
> ~ nix-shell -I nixpkgs=https://github.com/jonringer/nixpkgs/archive/f80fce4807244d322a15067c623b7f9cd066179e.tar.gz -p azure-cli --run fish
[nix]⋊> ~ az keyvault key show --name my-vault-key --vault-name my-vault | jq keys
[
  "attributes",
  "key",
  "managed",
  "releasePolicy",
  "tags"
]
[nix]⋊> ~ az keyvault key list --vault-name my-vault -otable
The command failed with an unexpected error. Here is the traceback:
cannot import name 'KeyVaultAuthentication' from 'azure.keyvault' (unknown location)
Traceback (most recent call last):
  File "/nix/store/h2r8lj1s2igzhmxzlqi3gxc0z6m0hfsn-python3.9-knack-0.9.0/lib/python3.9/site-packages/knack/cli.py", line 231, in invoke
    cmd_result = self.invocation.execute(args)
  File "/nix/store/014wqyb13cn1zjf1gvj1vbxv9g0w2017-python3.9-azure-cli-core-2.32.0/lib/python3.9/site-packages/azure/cli/core/commands/__init__.py", line 658, in execute
    raise ex
  File "/nix/store/014wqyb13cn1zjf1gvj1vbxv9g0w2017-python3.9-azure-cli-core-2.32.0/lib/python3.9/site-packages/azure/cli/core/commands/__init__.py", line 721, in _run_jobs_serially
    results.append(self._run_job(expanded_arg, cmd_copy))
  File "/nix/store/014wqyb13cn1zjf1gvj1vbxv9g0w2017-python3.9-azure-cli-core-2.32.0/lib/python3.9/site-packages/azure/cli/core/commands/__init__.py", line 692, in _run_job
    result = cmd_copy(params)
  File "/nix/store/014wqyb13cn1zjf1gvj1vbxv9g0w2017-python3.9-azure-cli-core-2.32.0/lib/python3.9/site-packages/azure/cli/core/commands/__init__.py", line 328, in __call__
    return self.handler(*args, **kwargs)
  File "/nix/store/s1faivcf7064hjslyyqfkq8pws1pwqgm-python3.9-azure-cli-2.32.0/lib/python3.9/site-packages/azure/cli/command_modules/keyvault/_command_type.py", line 100, in keyvault_command_handler
    client = client_factory(command_args['cmd'].cli_ctx, command_args)
  File "/nix/store/s1faivcf7064hjslyyqfkq8pws1pwqgm-python3.9-azure-cli-2.32.0/lib/python3.9/site-packages/azure/cli/command_modules/keyvault/_client_factory.py", line 147, in keyvault_data_plane_factory
    from azure.keyvault import KeyVaultAuthentication, KeyVaultClient
ImportError: cannot import name 'KeyVaultAuthentication' from 'azure.keyvault' (unknown location)
```
