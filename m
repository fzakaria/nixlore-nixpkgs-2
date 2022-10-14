From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jupyter: add env kernel option
Date: Fri, 14 Oct 2022 17:23:49 +0000
Message-ID: <118036.c1279274685@nixpkgs.nixlore.dev>
In-Reply-To: <118036@nixpkgs.nixlore.dev>
References: <118036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118036#issuecomment-1279274685
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to define `freeformType`, but I'm now getting the following error:

```
Cacheable portion of option doc build failed.
Usually this means that an option attribute that ends up in documentation (eg `default` or `description`) depends on the restricted module arguments `config` or `pkgs`.

Rebuild your configuration with `--show-trace` to find the offending location. Remove the references to restricted arguments (eg by escaping their antiquotations or adding a `defaultText`) or disable the sandboxed build for the failing module by setting `meta.buildDocsInSandbox = false`.

error: builder for '/nix/store/l8j6jn4dv2mcnb0dr9zzwxm7c8f4qslx-lazy-options.json.drv' failed with exit code 1
```

I could make it work by defining `freeformType = ...` outside kernel-options.nix and just merging it to the resulting attribute set after importing the file. But I would need to do that in two places because the file is imported in two places. Also, it feels wrong to define it outside kernel-options.nix because it should belong there. Any ideas what I'm doing wrong and how to fix this?

I don't have a strong opinion whether `env` should be defined as a NixOS option or just drop that commit and let it be supported with this `freeformType` solution. I'm ok with either way.
