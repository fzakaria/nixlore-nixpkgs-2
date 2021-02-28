From: "robertoszek" <robertoszek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma-bot: init at 0.8.6
Date: Sun, 28 Feb 2021 16:56:34 +0000
Message-ID: <114670.rc584325330@nixpkgs.nixlore.dev>
In-Reply-To: <114670.rc584316379@nixpkgs.nixlore.dev>
References: <114670@nixpkgs.nixlore.dev> <114670.rc584316379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114670#discussion_r584325330
X-GitHub-Login: robertoszek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pleroma-bot/default.nix b/pkgs/development/python-modules/pleroma-bot/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.8.6";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "85056df457a49f2adbd36349d821c9401003d91a753de6456ceb805770e38c13";
> +  };
> +
> +  doCheck = false;

The archive retrieved by ```fetchPypi``` doesn't include ```tests```, not sure how to go about that.
Would it be possible and/or acceptable to retrieve them some other way in order to run them? (checking the documentation I've not come across any example or mention of retrieving tests from a different source than the package itself).

I've added ```pythonImportsCheck``` in the meantime, as requested.
