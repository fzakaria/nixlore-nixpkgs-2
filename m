From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.b2: init at 0.8.0
Date: Sat, 21 May 2022 19:06:26 +0000
Message-ID: <173796.c1133753423@nixpkgs.nixlore.dev>
In-Reply-To: <173796@nixpkgs.nixlore.dev>
References: <173796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173796#issuecomment-1133753423
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @zowoq! I'm not sure what I'm doing wrong, but trying to use this in my configuration with Nix Flakes I am running into this:

```
╷
│ Error: Failed to load plugin schemas
│ 
│ Error while loading schemas for plugin components: Failed to obtain provider schema: Could not load the schema for provider registry.terraform.io/backblaze/b2: failed to instantiate provider "registry.terraform.io/backblaze/b2" to
│ obtain schema: Unrecognized remote plugin message: 
│ 
│ This usually means that the plugin is either invalid or simply
│ needs to be recompiled to support the latest protocol...
╵
```

I suspect it's a capitalization issue, as per:

```
 λ ls /nix/store/bhzpkwa0s8axr5nzqkmb0y2p6g0c0iih-terraform-1.2.0/libexec/terraform-providers/registry.terraform.io/
Backblaze
```

Notice that it's a capital B, whereas the registry url uses a small b.

EDIT: my configuration is simply `pkgs.terraform.withPlugins (p: [ p.b2 ])`. This happens when I run `terraform apply`. `terraform init` works fine.
