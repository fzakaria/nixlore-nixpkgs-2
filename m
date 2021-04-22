From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkPythonDerivation: validate propagatedBuildInputs and buildInputs use a matching python
Date: Thu, 22 Apr 2021 18:09:42 +0000
Message-ID: <120220.c825073473@nixpkgs.nixlore.dev>
In-Reply-To: <120220@nixpkgs.nixlore.dev>
References: <120220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120220#issuecomment-825073473
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It now blocks the build, @FRidh. Which changelog do you mean? NixOS? Nixpkgs hasn't really had a changelog in years.

Yes, NixOS, so it is add least findable without having to resort to `git log` and wade through all the merge commits.

>   * If 'flake8' provides executables, move the reference to 'flake8' in
    'hi-bogus' from propagatedBuildInputs to nativeBuildInputs

- If 'flake8' is used as a tool during the build, move the reference to 'flake8' in
    'hi-bogus' from propagatedBuildInputs to nativeBuildInputs
- If 'flake8' provides executables that need to be available during run-time, pass `makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ flake8 ]}" ];`
