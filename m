From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.cntr: init
Date: Tue, 23 Mar 2021 09:31:00 +0000
Message-ID: <114241.rc599403364@nixpkgs.nixlore.dev>
In-Reply-To: <114241.patch.b1672eee0cc0@nixpkgs.nixlore.dev>
References: <114241@nixpkgs.nixlore.dev> <114241.patch.b1672eee0cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114241#discussion_r599403364
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cntr.nix b/nixos/tests/cntr.nix
> @@ -0,0 +1,64 @@
> [...]
> +        };
> +      };
> +
> +      testScript = ''
> +        start_all()
> +        ${backend}.wait_for_unit("${backend}-nginx.service")
> +        ${backend}.sleep(1)
> +        result = ${backend}.succeed(

`sleep(1)` sounds like a source of flakiness. 

It is better to use:

```suggestion
        result = ${backend}.wait_until_succeeds(
```
