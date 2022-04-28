From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.advocate: init at 1.0.0
Date: Thu, 28 Apr 2022 20:46:05 +0000
Message-ID: <170802.rc861297390@nixpkgs.nixlore.dev>
In-Reply-To: <170802.patch.49764a9432a2@nixpkgs.nixlore.dev>
References: <170802@nixpkgs.nixlore.dev> <170802.patch.49764a9432a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170802#discussion_r861297390
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/advocate/default.nix b/pkgs/development/python-modules/advocate/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    requests
> +    six
> +    urllib3
> +  ];
> +
> +  # Tests fail while trying to import ./advocate/packages/ipaddress, couldn't figure why
> +  # The package itself seems to work fine
> +  doCheck = false;

```suggestion
  # Tests fail due to vendored ipaddress package and still fail due to network access if de-vendored.
  # The package itself seems to work fine
  doCheck = false;
```

I did some more testing. The package on pypi is old and vendored `ipaddress`. This was de-vendored in the current master branch. 
The tests still fail due to https://github.com/JordanMilne/Advocate/blob/74594fb8d65c20fd1bf5f2eda75619605d340533/test/test_advocate.py#L319
which calls 
```
test/test_advocate.py:55: in canonname_supported
    addrinfo = advocate_getaddrinfo("example.com", 0, get_canonname=True)
``
and makes a network call. This is not a test that can be deactivated, as it is in the decorator. 
So I guess we should just disable tests altogether.
