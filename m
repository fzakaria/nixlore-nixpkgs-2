From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.qutip: init at 4.5.2
Date: Tue, 24 Nov 2020 19:17:53 +0000
Message-ID: <103412.rc529819745@nixpkgs.nixlore.dev>
In-Reply-To: <103412.rc521206626@nixpkgs.nixlore.dev>
References: <103412@nixpkgs.nixlore.dev> <103412.rc521206626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103412#discussion_r529819745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
> @@ -0,0 +1,65 @@
> +{ stdenv
> +, lib

> I take that to mean that lib is unused?

It is not really unused but the one place it is used it can easily be replaced with ``stdenv.lib``. Tbh it is just a nitpick to have less inputs. It does not really change anything functional wise.

> It appears that this bot also doesn't like the maintainer name (mcncm, i.e. me) isn't in scope. Should it be an attribute of maintainers? Why is this building successfully for me if there's an undefined variable?

You need to add yourself to https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix. The contributing guide requires to do that in a separate commit. The commit message should look like ``maintainers: add name``.

> The bot grahamcofborg-eval failed with the message, "This PR does not cleanly list package outputs after merging." What does that mean? What can I do to fix it?

If you follow the details link you can read the log which complains about the missing maintainer.

```
undefined variable 'mcncm' at 
```

https://gist.github.com/GrahamcOfBorg/02f8ab994b78fc43abd018687bec154c
