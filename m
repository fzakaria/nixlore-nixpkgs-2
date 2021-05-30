From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman-dnsname: init
Date: Sun, 30 May 2021 01:03:48 +0000
Message-ID: <124589.rc642002015@nixpkgs.nixlore.dev>
In-Reply-To: <124589.patch.54f2f1e5f1c7@nixpkgs.nixlore.dev>
References: <124589@nixpkgs.nixlore.dev> <124589.patch.54f2f1e5f1c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124589#discussion_r642002015
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman-dnsname.nix b/nixos/modules/virtualisation/podman-dnsname.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ;
> +
> +  cfg = config.virtualisation.podman.dnsname;
> +
> +in
> +{
> +  options = {
> +    virtualisation.podman.dnsname = {

I'm not necessarily :-1:  on this but it doesn't seem quite right? By itself It's an option to add the `dnsname` plugin path to `containersConf` which we'll also have (manually) via `containersConf.cniPlugins`?

Could we do `virtualisation.podman.defaultNetwork.dnsname.enable` which adds the config and sets the plugin path?

I think that may also better align the options with your comment about a possible future rename?
