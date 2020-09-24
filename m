From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: replace docker shim with CRI-O
Date: Thu, 24 Sep 2020 09:45:06 +0000
Message-ID: <96084.rc494181258@nixpkgs.nixlore.dev>
In-Reply-To: <96084.rc494164418@nixpkgs.nixlore.dev>
References: <96084@nixpkgs.nixlore.dev> <96084.rc494164418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96084#discussion_r494181258
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/addons/dns.nix b/nixos/modules/services/cluster/kubernetes/addons/dns.nix
> @@ -51,21 +51,16 @@ in {
> [...]
>  
>      coredns = mkOption {
> -      description = "Docker image to seed for the CoreDNS container.";
> +      description = "Container image used for the CoreDNS container.";
>        type = types.attrs;
>        default = {
>          imageName = "coredns/coredns";
> -        imageDigest = "sha256:493ee88e1a92abebac67cbd4b5658b4730e0f33512461442d8d9214ea6734a9b";

Yep, we can keep it. Reverted that change :+1:
