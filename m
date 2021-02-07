From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-ls: init at 0.67.0
Date: Sun, 07 Feb 2021 09:48:23 +0000
Message-ID: <107424.c774644372@nixpkgs.nixlore.dev>
In-Reply-To: <107424@nixpkgs.nixlore.dev>
References: <107424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107424#issuecomment-774644372
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee Just take note that there is also #99330 which this PR is based on. That PR predates this one by over two months.

The main difference is the wrapper script used here instead of `makeWrapper` in mine. As I commented there, I don't think a separate script is necessary,  since it mostly just handles arguments like `-Xmx` which can be passed more simply via `JAVA_OPTS`. My main criticism was that if this approach is to be supported, it means adding a new script parameter each time someone wants another Java option supported. Support for `--java-opts` has since been added to this PR, but that eliminates the need for the script entirely in my opinion. Otherwise there will be two ways to specify these parameters (`--xmx 2g` or `--java-opts "-Xmx2g"`), which while not a problem, is just not necessary. 

That being said, from a user perspective, both PRs will deliver the same functionality. Also, I admittedly wasn't familiar with this way of building a wrapper script with `substituteInPlace`, so perhaps that is actually the more idiomatic approach in Nix.

@jlesquembre I think we should come to some sort of a decision here on which PR we will go with. Given how little they differ, this is a bit of a waste of time to have the code reviewed twice. You opened this PR over two months after mine, but if it is the better approach, I'd be OK to close mine. It's just that the difference is so minor, that I'm having trouble deciding whether that is the case.

In retrospect, I think it would have been better for you to have commented your suggestions on my PR instead of opening a separate one, or at least linked to my PR in your description so that the fact that yours is a duplicate is more obvious.
