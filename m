From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Tue, 31 Oct 2023 12:25:35 +0000
Message-ID: <257100.rc1377506013@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1376766350@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1376766350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1377506013
X-GitHub-Login: Ma27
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

> like these to proper lib.trivial:

To make sure I'm not misunderstanding you: you're talking about `lib/trivial.nix` itself, correct?

> no lastModified since now Flakes always provide lastModifiedDate

Good point. Was there for historical reasons only I guess.

> You will have to remove the rec from lib/trivial.nix though in order for version to be updated correctly.

That can be done independently of the other changes you suggested here IMHO.

That said, the downside is that you'll have to touch the entire code affecting `.version-suffix` because that's where the `{lastmodified}.{shortrev}` thing actually comes from in the non-flake case.

> but not necessary since it can easily be computed

Not necessarily because git IIRC determines a length that makes each short rev unique (I think hardcoding a short-rev to e.g. 8 may cause a few collisions already).
