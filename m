From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-psw: init package and module
Date: Wed, 08 Dec 2021 13:07:22 +0000
Message-ID: <148593.c988799570@nixpkgs.nixlore.dev>
In-Reply-To: <148593@nixpkgs.nixlore.dev>
References: <148593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148593#issuecomment-988799570
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following [a discussion](https://github.com/NixOS/nixpkgs/pull/148593#discussion_r763801727) with @tomberek, I decided to take a different approach regarding the users and groups involved. I considered opening another PR following the merge of this one but I think it makes sense to discuss and ideally incorporate the changes in this PR already:

- Add a new config options attribute `hardware.cpu.intel.sgx.provision`. If `enabled = true`, it installs a udev rule to set the `user`, `group` and `mode` for the SGX provisioning device (`/dev/sgx_provision`). The `user` defaults to `root`, the `group` to `sgx_prv` and the mode to `0660`. As a result, a user has to join the configured group to access the provisioning device. I didn't deem a dedicated release note entry necessary for the module. I'm happy to create one if you want me to.
- Cherry-picked #148649 (currently not part of the PR's base) which creates and assigns the group `sgx` to the `sgx_enclave` device with permissions `0660`. That means, a user has to join the `sgx` group to create SGX application enclaves.
- To reflect these changes, the AESM service now runs as a dynamically allocated systemd user (`DynamicUser=`) with a primary group of `sgx` and the supplementary group `sgx_prv`. The runtime directory is set to `0750` to limit access to the AESM UNIX socket to members of the `sgx` group. Set the state directory permissions to `0700` to only allow the service user to access its contents. 
- As a result, we don't need the AESM-bundled udev rules anymore. Those rules set the `sgx_enclave` device mode to `0666` allowing anybody to create SGX application enclaves. This is actually a bit more liberal than I'd like and also overrides the systemd mode of `0660`. The recent changes keep the systemd udev rule for `sgx_enclave` and adapt a similar approach for `sgx_provision`.

I'm going to rebase those commits as soon as I heard back from you. I didn't do that yet to make it easier to review the latest changes.
