From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-completion: fix build on darwin (#107768)
Date: Tue, 29 Dec 2020 17:34:02 +0000
Message-ID: <107813.c752175600@nixpkgs.nixlore.dev>
In-Reply-To: <107813@nixpkgs.nixlore.dev>
References: <107813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107813#issuecomment-752175600
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the files which caused issues were part of the testing framework.. do we still have tests?

They are there, probably mangled on OSX. I don't think the current derivation executes any of the tests.
The derivation mentions:

```
  # tests are super flaky unfortunately, and regularily break.
  # let's disable them for now.
  doCheck = false;
  ```

> why does this cause so many rebuilds...

Because all these packages depend on bash-completions, presumably because they ship their own. That's why it's targeted at staging rather than master
