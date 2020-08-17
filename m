From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.taskserver: Port to python
Date: Mon, 17 Aug 2020 11:20:11 +0000
Message-ID: <93413.rc471411688@nixpkgs.nixlore.dev>
In-Reply-To: <93413.rc471045861@nixpkgs.nixlore.dev>
References: <93413@nixpkgs.nixlore.dev> <93413.rc471045861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93413#discussion_r471411688
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/taskserver.nix b/nixos/tests/taskserver.nix
> @@ -105,187 +105,178 @@ in {
> [...]
> +        return f"su - {user} -c {quote(cmd)}"
> +
> +
> +    def no_extra_init(client, org, user):
> +        pass
> +
> +
> +    def setup_clients_for(org, user, extra_init=no_extra_init):

Just to keep the call site slightly simpler, I guess. This is longer than it needs to be, though, since the `no_extra_init` function could be replaced by just `lambda: None`.
