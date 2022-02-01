From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 01 Feb 2022 15:18:34 +0000
Message-ID: <153386.c1026957667@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1026957667
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, we shouldn't do it even temporarily (since temporary things have a tendency to become permanent). Like I said before, I don't want to go back to every fetcher in the Nix ecosystem producing inconsistent names. And it shouldn't be the case that changing the name of a repo or switching from a tag to a revision triggers a rebuild.

I agree that this isn't ideal. However, there's not a single instance (that I could find) of `fetchFromGithub` being used as a mirror with other sources. So the desire to have `fetchFromGitHub` act like the other fetchers by default doesn't seem to provide value in the normal use case.

I guess I'm optimizing for the human experience, and trying to avoid stale FODs. While retaining "source" as the derivation name is optimising for the nix experience.

I think it makes sense for the exception be: "To use alongside builtins.fetch*, please pass `name = "source";`". Rather than the default be: "When updating a `fetchFromGitHub` FOD, be sure to invalidate the existing hash, then run the build to determine the new hash, then replace hash. If you forget to update the hash, it's likely that you will be unaware of it; and a reviewer may have the existing FOD in their nix store and unaware that it's stale as well. This can result in stale packages existing with mismatching metadata."

With the changes in this PR, the default is: "`fetchFromGitHub` will faill with the hash difference if stale". Which I think is a much better user experience.
