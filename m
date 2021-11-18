From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam: Verify /etc/pam.d/* file contents
Date: Thu, 18 Nov 2021 14:21:50 +0000
Message-ID: <146467.rc752288479@nixpkgs.nixlore.dev>
In-Reply-To: <146467@nixpkgs.nixlore.dev>
References: <146467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146467#discussion_r752288479
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pam.nix b/nixos/tests/pam.nix
> @@ -0,0 +1,28 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("default.target")
> +
> +    machine.wait_for_file("/etc/pam.d/chfn")
> +    with open("/etc/pam.d/chfn") as file_handle:

This doesn't work. It is not like Python has access to the VM that is running the tests, so you need to interact it with the methods from the `machine` object.

For example:

```
machine.succeed("cat /etc/pam.d/chfn | grep 'something'")
```

And yeah, AFAIK you're limited to shell here sadly.
