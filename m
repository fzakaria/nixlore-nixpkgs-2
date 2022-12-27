From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make fetchFromGitHub & friends overridable
Date: Tue, 27 Dec 2022 11:52:31 +0000
Message-ID: <158968.c1365847075@nixpkgs.nixlore.dev>
In-Reply-To: <158968@nixpkgs.nixlore.dev>
References: <158968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158968#issuecomment-1365847075
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The interactions with #119942 are certainly interesting, although I don't think this PR is completely obsoleted by it. Take the common use case where I want to override version + source hash.

- Formerly: You need to override the version field and the complete source attribute `.overrideAttrs (old: rec { version = "42"; src = fetchFromGitHub { inherit version; owner = …; repo = …; hash = …; }; })`
- With #119942: Overriding the version will also override it in the source fetcher, but this does not help you because you still have to update the hash. So same as above
- With this PR: you can override only the source hash and version, but still need to do the version twice `.overrideAttrs (old: rec { version = "42"; src = old.src.override { inherit version; hash = …; }; })`
- With both: the following should work `.overrideAttrs (old: { version = "42"; src = old.src.override { hash = …; }; })`
