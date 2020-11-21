From: "lejonet" <lejonet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/packetbeat: Add packetbeat module
Date: Sat, 21 Nov 2020 15:42:37 +0000
Message-ID: <97152.rc528209748@nixpkgs.nixlore.dev>
In-Reply-To: <97152.rc528208630@nixpkgs.nixlore.dev>
References: <97152@nixpkgs.nixlore.dev> <97152.rc528208630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97152#discussion_r528209748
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

This is indeed YAML in a string, and the reason why its YAML in a string, is that I have no idea how to turn it into the nix equivalent, mainly because I'm not entirely sure what YAML its actually using. It looks like its a legit expression, pythonesque. I can see that the statements after then and else are objects, but how I would represent the actual expression I don't know.
