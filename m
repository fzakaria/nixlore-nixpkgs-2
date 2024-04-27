From: "bam80" <bam80@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Sat, 27 Apr 2024 18:54:20 +0000
Message-ID: <234615.rc1581888866@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1291812287@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1291812287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1581888866
X-GitHub-Login: bam80
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,266 @@
> [...]
> +  mkPrimitive = t: v: {
> +    _type = "gvariant";
> +    type = t;
> +    value = v;
> +    __toString = self: "@${self.type} ${toString self.value}"; # https://docs.gtk.org/glib/gvariant-text.html
> +  };
> +
> +  type = {

I'm not sure was it documented after all?
I don't see any evidence of touching documentation.
