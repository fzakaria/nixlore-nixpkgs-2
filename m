From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prosody: 0.11.13 -> 0.12.0
Date: Sat, 23 Apr 2022 09:56:37 +0000
Message-ID: <169802.rc856874656@nixpkgs.nixlore.dev>
In-Reply-To: <169802.rc856673037@nixpkgs.nixlore.dev>
References: <169802@nixpkgs.nixlore.dev> <169802.rc856673037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169802#discussion_r856874656
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slixmpp/default.nix b/pkgs/development/python-modules/slixmpp/default.nix
> @@ -39,6 +39,8 @@ buildPythonPackage rec {
>        src = ./hardcode-gnupg-path.patch;
>        inherit gnupg;
>      })
> +    # Upstream MR: https://lab.louiz.org/poezio/slixmpp/-/merge_requests/198
> +    ./0001-xep_0030-allow-extra-args-in-get_info_from_domain.patch

Read the commit message.

```
Note. I can't directly apply the upstream patch: the pypi release
lacks the integration tests directory for some reason. I had to
manually butcher the patch and remove the part modifying the
integration test.
```
