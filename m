From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Tue, 31 Oct 2023 08:49:18 +0000
Message-ID: <257100.rc1377238473@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1376766350@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1376766350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1377238473
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/__flake-version-info.nix b/lib/__flake-version-info.nix
> @@ -0,0 +1,17 @@
> [...]
> +finalLib: prevLib: # lib overlay
> +
> +{
> +  trivial = prevLib.trivial // {
> +    versionSuffix =
> +      ".${finalLib.substring 0 8 (self.lastModifiedDate or self.lastModified or "19700101")}.${self.shortRev or "dirty"}";
> +    version = finalLib.trivial.release + finalLib.trivial.versionSuffix;
> +    revisionWithDefault = default: self.rev or default;

> `trivial`

I don't think this is insignificant or self-evident.

> re-usable

Not sure if that should be a goal here.

> test and document this functionality

Good point, but `lib/tests` can import a file like this to achieve that.
