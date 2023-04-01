From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailutils: fix testsuite failure caused by unsupported weak hashes
Date: Sat, 01 Apr 2023 11:49:55 +0000
Message-ID: <224196.rc1155100140@nixpkgs.nixlore.dev>
In-Reply-To: <224196.patch.f08a02991b6e@nixpkgs.nixlore.dev>
References: <224196@nixpkgs.nixlore.dev> <224196.patch.f08a02991b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224196#discussion_r1155100140
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch b/pkgs/tools/networking/mailutils/don-t-use-descrypt-password-in-the-test-suite.patch
> @@ -0,0 +1,59 @@
> [...]
> +To start using different hash methods, it is not sufficient to replace
> +the password hash in testsuite/etc/passwd.in, because differently
> +hashed passwords contain '$' characters (e.g.
> +$y$j9T$lP8UWS9GZ4zfeTVDpmtbr1$dVozXOvWQXLQyhWGX7YyW8TIQTg8EfQLUzYPp3WCWo9)
> +and the test suite replaces '$'-starting strings with values of the
> +corresponding variables. Since I've not found a way to escape dollars
> +for TCL's subst function, we do not hardcode the passwd hash directly
> +to the file, bug generate it dynamically as replace it in the file via

Nitpick: bug -> but
