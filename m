From: "anandsuresh" <anandsuresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] terraform-providers: Terraform 0.13 compatibility
Date: Wed, 30 Jun 2021 20:25:18 +0000
Message-ID: <99198.c871703869@nixpkgs.nixlore.dev>
In-Reply-To: <99198@nixpkgs.nixlore.dev>
References: <99198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99198#issuecomment-871703869
X-GitHub-Login: anandsuresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE: Fixed the issue. I was missing a `postBuild` script in the `buildGoModule` that was causing the compiled provider binary to NOT have the version number appended to the filename, as expected. Once I added that `postBuild` step, it works like a charm! Sorry for the noise.

I'm seeing this in nixpkgs v21.05. In my case, I'm building my TF modules from source, and they are being dropped into the `/nix/store/qz2ahhd4g3nsrjlykwgs54ssb42lz8ck-terraform-0.15.4/plugins`. I can see the compiled providers there, but I am still receiving an error.

```
$ terraform  init

Initializing the backend...

Initializing provider plugins...
- Finding cloudflare/cloudflare versions matching "2.23.0"...
╷
│ Error: Failed to query available provider packages
│
│ Could not retrieve the list of available versions for provider cloudflare/cloudflare: provider registry.terraform.io/cloudflare/cloudflare was not found in any of
│ the search locations
│
│   - /nix/store/qz2ahhd4g3nsrjlykwgs54ssb42lz8ck-terraform-0.15.4/plugins

$ ls -la /nix/store/qz2ahhd4g3nsrjlykwgs54ssb42lz8ck-terraform-0.15.4/plugins
total 16
dr-xr-xr-x 7 anand admin 224 Dec 31  1969 .
dr-xr-xr-x 4 anand admin 128 Dec 31  1969 ..
dr-xr-xr-x 3 anand admin  96 Dec 31  1969 registry.terraform.io
-r-xr-xr-x 1 anand admin 201 Dec 31  1969 terraform-provider-cloudflare_v2.23.0
-r-xr-xr-x 1 anand admin 195 Dec 31  1969 terraform-provider-external_v2.1.0
-r-xr-xr-x 1 anand admin 187 Dec 31  1969 terraform-provider-null_v3.1.0
-r-xr-xr-x 1 anand admin 193 Dec 31  1969 terraform-provider-proxmox_v2.7.2

$ terraform providers

Providers required by configuration:
.
└── provider[registry.terraform.io/cloudflare/cloudflare]

```

The suggested fix to run `terraform state replace-provider` does not apply to my case since this is a new codebase and there is no `.tfstate` file at this stage. Has anyone else encountered this issue before?

Update: If I switch my configuration to to use `nixpkgs/cloudflare` as opposed to `cloudflare/cloudflare` as the `source` in the `required_providers` block, the `terraform init` succeeds. However, all subsequent commands fail with the same error as documented above by @grahamc.

```
$ terraform  init

Initializing the backend...

Initializing provider plugins...
- Finding latest version of nixpkgs/cloudflare...
- Installing nixpkgs/cloudflare v2.23.0...
- Installed nixpkgs/cloudflare v2.23.0 (unauthenticated)

Terraform has created a lock file .terraform.lock.hcl to record the provider
selections it made above. Include this file in your version control repository
so that Terraform can guarantee to make the same selections by default when
you run "terraform init" in the future.

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.

$ terraform validate
╷
│ Error: Could not load plugin
│
│
│ Plugin reinitialization required. Please run "terraform init".
│
│ Plugins are external binaries that Terraform uses to access and manipulate
│ resources. The configuration provided requires plugins which can't be located,
│ don't satisfy the version constraints, or are otherwise incompatible.
│
│ Terraform automatically discovers provider requirements from your
│ configuration, including providers used in child modules. To see the
│ requirements and constraints, run "terraform providers".
│
│ failed to instantiate provider "registry.terraform.io/nixpkgs/cloudflare" to obtain schema: Unrecognized remote plugin message:
│
│ This usually means that the plugin is either invalid or simply
│ needs to be recompiled to support the latest protocol.
│
```
