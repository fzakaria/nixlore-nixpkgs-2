From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deemix: init at 2.0.16
Date: Sat, 06 Mar 2021 14:02:04 +0000
Message-ID: <108942.rc588885819@nixpkgs.nixlore.dev>
In-Reply-To: <108942.rc587962346@nixpkgs.nixlore.dev>
References: <108942@nixpkgs.nixlore.dev> <108942.rc587962346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108942#discussion_r588885819
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-py/default.nix b/pkgs/development/python-modules/deezer-py/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +    eventlet
> +  ];
> +
> +  doCheck = false; # tcp: protocol not found

It fails the same way tests do:
```
File "/nix/store/rdgah0m8hww9pidmjbay2hjf81hnyzmj-python3.8-dnspython-1.16.0/lib/python3.8/site-packages/dns/rdtypes/IN/WKS.py", line 25, in <module>
    _proto_tcp = socket.getprotobyname('tcp')
OSError: protocol not found
```
