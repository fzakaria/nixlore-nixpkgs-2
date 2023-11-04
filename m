From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Sat, 04 Nov 2023 17:11:24 +0000
Message-ID: <257100.rc1382431300@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1376768427@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1376768427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1382431300
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/__flake-version-info.nix b/lib/__flake-version-info.nix
> @@ -0,0 +1,17 @@
> [...]
> +self: # from the flake
> +
> +finalLib: prevLib: # lib overlay
> +
> +{
> +  trivial = prevLib.trivial // {
> +    versionSuffix =
> +      ".${finalLib.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";

> Where are you thinking of documenting this though?

Didn't bother to find a suitable place yet because I wanted the other stuff to get resolved first :upside_down_face: 

> Because it wouldn't really fit into the docs for lib.trivial.versionSuffix, since it would be specific to Flakes

Oh so we have some basic documentation about that already? I'm afraid I fail to find it right now, but may I ask where?

> since it would be specific to Flakes

It's even just the "edge" case of a local path override where the suffix looks different, so I'd argue that it would be OKish.

> but I feel like anything documented in lib should apply generally.

I mean, we effectively have two ways of using lib (this change also applies to the `nixpkgs/lib` flake itself), so it seems OK to me to mention a slightly different behavior when using one of them.
