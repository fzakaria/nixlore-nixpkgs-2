From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/packetbeat: Add packetbeat module
Date: Sat, 21 Nov 2020 17:10:13 +0000
Message-ID: <97152.rc528219101@nixpkgs.nixlore.dev>
In-Reply-To: <97152.rc528208630@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev> <97152.rc528208630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152#discussion_r528219101
X-GitHub-Login: lejonet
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

This should be solved now, made them into nested attrsets
