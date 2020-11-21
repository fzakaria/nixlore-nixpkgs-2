From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/packetbeat: Add packetbeat module
Date: Sat, 21 Nov 2020 15:31:54 +0000
Message-ID: <97152.rc528208630@nixpkgs.nixlore.dev>
In-Reply-To: <97152.patch.e4fd8ffa5444@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev> <97152.patch.e4fd8ffa5444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152#discussion_r528208630
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -0,0 +1,269 @@
> [...]
> +          processors =  [
> +            '''
> +              if.contains.tags: forwarded
> +              then:
> +                - drop_fields:
> +                  fields: [host]
> +              else:
> +                - add_host_metadata: ~

Is this yaml in a string? Shouldn't this be turned into the Nix equivalent?
