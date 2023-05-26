From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Fri, 26 May 2023 18:33:02 +0000
Message-ID: <225912.c1564777188@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1564777188
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next step could be to prepare a PR, introducing

- [ ] A NixOS module that adds the required `nix.settings.system-features` and adds/extends the `nix.settings.pre-build-hook`
- [ ] The very basic "GPU can be detected" passthru tests:
  - [ ] `nvmlInit()`
  - [ ] `torch.cuda.is_available()`
  - [ ] `tf.config.list_physical_devices('GPU')`
  - [ ] ...
  - [ ] [Optional] Just to make the case more appealing to people and to test how far we can go: it would be really nice to code up a NixOS test that runs blender in a virtual machine, goes `Edit -> Preferences -> System -> CUDA` and confirms that there's a GPU in the list 🙃

We should expect a "why don't you do it in a flake" response, among other things.
Personally, I think it's very interesting to have everything set in nixpkgs and to benefit from its monorepo structure.
Without it the effort gets sparse
