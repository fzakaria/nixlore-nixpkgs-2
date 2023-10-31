From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Tue, 31 Oct 2023 17:41:11 +0000
Message-ID: <257100.rc1377959414@nixpkgs.nixlore.dev>
In-Reply-To: <257100.rc1376766350@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.rc1376766350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1377959414
X-GitHub-Login: infinisil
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

> you're talking about `lib/trivial.nix` itself, correct?

Yes.



> That said, the downside is that you'll have to touch the entire code affecting `.version-suffix` because that's where the `{lastmodified}.{shortrev}` thing actually comes from in the non-flake case.

No I'm thinking to change the definition of `revisionWithDefault` https://github.com/NixOS/nixpkgs/blob/0a1051cba784efc392695736399c17e51e687e44/lib/trivial.nix#L212-L221 to have an extra `if` condition to use `lib.trivial.revision` if it's not `null`. But I'm not insisting on that, I think it's okay the way this PR is now.



> Not necessarily because git IIRC determines a length that makes each short rev unique (I think hardcoding a short-rev to e.g. 8 may cause a few collisions already).

Ah true, I guess the short revs would still be prone to collisions over longer time though. I'd prefer a sufficiently long constant short rev length that is reasonably collision resistant for the future.
