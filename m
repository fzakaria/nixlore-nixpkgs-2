From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sssd: fix race condition in test
Date: Sun, 09 Oct 2022 21:58:09 +0000
Message-ID: <195230.rc990845742@nixpkgs.nixlore.dev>
In-Reply-To: <195230.patch.51b9e2857f05@nixpkgs.nixlore.dev>
References: <195230@nixpkgs.nixlore.dev> <195230.patch.51b9e2857f05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195230#discussion_r990845742
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/sssd-ldap.nix b/nixos/tests/sssd-ldap.nix
> @@ -91,6 +91,8 @@ in import ./make-test-python.nix ({pkgs, ...}: {
>      machine.start()
>      machine.wait_for_unit("openldap.service")
>      machine.wait_for_unit("sssd.service")
> +    if "${testUser}" not in machine.succeed("getent passwd ${testUser} || true"):

```suggestion
    if "${testUser}" not in machine.execute("getent passwd ${testUser}")[1]:
```

Since you don't care about the exit status anyway.
