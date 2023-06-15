From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: add tests
Date: Thu, 15 Jun 2023 16:01:50 +0000
Message-ID: <237933.rc1231235937@nixpkgs.nixlore.dev>
In-Reply-To: <237933.patch.fd800d851f46@nixpkgs.nixlore.dev>
References: <237933@nixpkgs.nixlore.dev> <237933.patch.fd800d851f46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237933#discussion_r1231235937
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qownnotes.nix b/nixos/tests/qownnotes.nix
> @@ -0,0 +1,72 @@
> [...]
> +    with subtest("Check QOwnNotes version on CLI"):
> +        ${aliceDo "qownnotes --version >&2 &"}
> +
> +        machine.wait_for_console_text("QOwnNotes ${pkgs.qownnotes.version}")
> +
> +    with subtest("Ensure QOwnNotes starts"):
> +        # start QOwnNotes window
> +        ${aliceDo "qownnotes >&2 &"}

```suggestion
        ${aliceDo "qownnotes"}
```
same as above
