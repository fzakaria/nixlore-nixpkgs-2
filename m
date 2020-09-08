From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pydrive2: init at 1.10.0
Date: Tue, 08 Sep 2020 19:02:46 +0000
Message-ID: <97415.rc485134267@nixpkgs.nixlore.dev>
In-Reply-To: <97415.rc485125236@nixpkgs.nixlore.dev>
References: <97415@nixpkgs.nixlore.dev> <97415.rc485125236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97415#discussion_r485134267
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydrive2/default.nix b/pkgs/development/python-modules/pydrive2/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, python3 }:
> +
> +python3.pkgs.buildPythonPackage rec {

Before trying to handle Python 2 vs 3, I received the error: `google-api-core-1.22.1 not supported for interpreter python2.7.` I'm reasonably confident this comes from...

https://github.com/NixOS/nixpkgs/blob/33402a812d5c0addb206d15e1426df007eea8b73/pkgs/development/python-modules/google_api_core/default.nix#L9

... transitively due to `google_api_python_client`.

I was unable to get incantations of `disabled = ! isPy3k` or `disabled = isPy27` to work... builds still gave me a Python 2 interpreter error. I ended up with a pattern that worked by cribbing from other PRs.

What am I missing?
