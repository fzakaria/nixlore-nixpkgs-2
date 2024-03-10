From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Sun, 10 Mar 2024 20:38:23 +0000
Message-ID: <251598.c1987355182@nixpkgs.nixlore.dev>
In-Reply-To: <251598@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#issuecomment-1987355182
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pushed some updates to this since kanidm is steadily approaching a stable release by now, and so I though this might be a good time to revisit this.

Changes:
- Removed jank. No more database editing, no more scripting using the kanidm CLI. I've written a new [provisioning utility](https://github.com/oddlama/kanidm-provision) that uses the kanidm API instead of relying on the CLI util (which should not be used for scripting according to kanidm). This is a lot faster (30s to below 1s) and more controllable in the future.
- Since provisioning secrets is explicitly against kanidm's goal of being the only source of truth, this will not be supported upstream. The only remaining option thus was to patch kanidm. I've included two optional patches here, one allows setting the admin credential when recovering accounts and the other adds an endpoint to set oauth2 basic secrets. These patches are only required when any secret should be provisioned, the regular provisioning can be used without them. When a user tries to set a secret provisioning option, an assert automatically hints at the correct option which is `services.kanidm.package = pkgs.kanidm.withSecretProvisioning;`. This was chosen so the original kanidm package is not by default affected by any patches.
- Setting `present = false;` is no longer required by default (there now an option for this called `autoRemove`). The new utility can reliably track which entities it creates and thus remove them again if needed.
- Some new options can now be provisioned, like claim maps and PKCE disable.

I've chosen to go with person, group and oauth2 provisioning for now, which suffices for classical homelab SSO and OIDC use cases. In theory we can also have unix user/group stuff, ssh key and radius provisioning in the future, but cut the scope here for now.

The NixOS tests for provisioning are not as exhaustive as I'd like them to be, so I'll address this tomorrow. Feel free to leave your suggestions here :)
