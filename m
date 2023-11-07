From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Tue, 07 Nov 2023 16:06:33 +0000
Message-ID: <257100.rc1385174445@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1376768427@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1376768427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1385174445
X-GitHub-Login: infinisil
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

> Oh so we have some basic documentation about that already? I'm afraid I fail to find it right now, but may I ask where?

[We do indeed](https://nixos.org/manual/nixpkgs/unstable/#function-library-lib.trivial.versionSuffix) :slightly_smiling_face: ([source](https://github.com/NixOS/nixpkgs/blob/8ad872b2f923793abc8822cce462fbad03dec237/lib/trivial.nix#L200))
