From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: add tests
Date: Thu, 15 Jun 2023 16:14:09 +0000
Message-ID: <237933.rc1231252191@nixpkgs.nixlore.dev>
In-Reply-To: <237933.rc1231235605@nixpkgs.nixlore.dev>
References: <237933@nixpkgs.nixlore.dev> <237933.rc1231235605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237933#discussion_r1231252191
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qownnotes.nix b/nixos/tests/qownnotes.nix
> @@ -0,0 +1,72 @@
> [...]
> +    aliceDo = cmd: ''machine.succeed("su - alice -c '${cmd}' >&2 &");'';
> +    in ''
> +    with subtest("Ensure X starts"):
> +        start_all()
> +        machine.wait_for_x()
> +
> +    with subtest("Check QOwnNotes version on CLI"):
> +        ${aliceDo "qownnotes --version >&2 &"}

Thank you very much!
