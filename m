From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pass-secret-service: init at unstable-2020-04-12
Date: Wed, 04 Nov 2020 18:00:54 +0000
Message-ID: <102764.rc517531511@nixpkgs.nixlore.dev>
In-Reply-To: <102764.rc517449744@nixpkgs.nixlore.dev>
References: <102764@nixpkgs.nixlore.dev> <102764.rc517449744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102764#discussion_r517531511
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    click
> +    colorama
> +    pexpect
> +  ] ++ optionals (pythonOlder "3.4") enum34;
> +
> +  # It seemed difficult to get the tests working..

The tests require, for instance, gpg and then I get errors like:

```
gpg: Fatal: can't create directory '/homeless-shelter/.gnupg': No such file or directory
```

Do you have ideas how to solve this? Should I create some temporary directory and set it as the home directory in the check phase?

Similary, the tests seem to require git for some reason and then i get errors that some basic information needs to be set. I set them in `preCheck` as follows:

```
    git config --global user.email "you@example.com"
    git config --global user.name "Your Name"
```

But then I get an error:

```
error: could not lock config file /homeless-shelter/.gitconfig: No such file or directory
```

So, a similar home directory issue.
