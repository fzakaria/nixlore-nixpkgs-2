From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: make rlwrap optional in wrapper
Date: Thu, 10 Aug 2023 17:14:26 +0000
Message-ID: <248207.c1673604081@nixpkgs.nixlore.dev>
In-Reply-To: <248207@nixpkgs.nixlore.dev>
References: <248207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248207#issuecomment-1673604081
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my opinion no, it would be surprising to rename the binary and also this is an explicit option from the user, so if the user is enabling it they should know the consequences.
> 
> Remember the user can always add themselves the 2 binaries separately if they want, it is really easy to do with `runCommand` or something else to create a separate derivation.
> 
> I do think we may need a comment though explaining what this is used for and the known issues.

I agree with @thiagokokada here. I prefer leaving off `rlwrap` as default and having 1 binary.

IMO is a relatively common pattern in nixpkgs to have a wrapped + unwrapped version of a program, where the wrapped version is the default. I think that 2 different binary names, depending on if we use `rlwrap` or not, is more confusing. 

@sg-qwt wrote:
> you want to explain people to use bb without rlwrap every-time?

With this PR, `rlwrap` is disabled by default, most users will use the default version. If a user knows how to enable it, they are going to read the comments about the potential issues. (I'm updating the original PR with links to this discussion).

Also, if you want to have 2 different binaries, you can do something like this:

```nix
packages = [
  pkgs.babashka-unwrapped
  (pkgs.babashka.overrideAttrs (old: {
    doInstallCheck = false;
    installPhase = old.installPhase +
      ''
        mv $out/bin/bb $out/bin/bbb
      '';
  }))
]
```

Going one step back, the original motivation to add a wrapper was:
- Babashka depends on Java, I wanted to make that dependency explicit.
- Babashka also depends on `clojure-tools`. I also wanted to make that dependency explicit.

Given that I was introducing a wrapper, it made sense to me to also use `rlwrap` in the wrapper. Since you noticed some issues, it makes sense to make `rlwrap` optional, but I still think is a good idea to leave it there, users can step in if they want.
