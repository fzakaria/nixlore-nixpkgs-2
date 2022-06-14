From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Tue, 14 Jun 2022 07:54:52 +0000
Message-ID: <167249.rc896495688@nixpkgs.nixlore.dev>
In-Reply-To: <167249.rc895671410@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.rc895671410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r896495688
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    requests
> +    stem
> +    waitress
> +  ];
> +
> +  # Disable tests because they require network connection
> +  doCheck = false;
> +

Thank you for the hints!

Unfortunately [it seems](https://github.com/benbusby/whoogle-search/blob/b2c524bc3eb5a2123a6a7e2dd785b65c253001ae/app/utils/bangs.py#L20=) the whoogle requires external connection during its start.

So, the `nixosTests.whoogle-search` test works as expected but during the service start I am getting following exception:
```
...
machine # [  100.147594] whoogle-search[599]:     raise ConnectionError(e, request=request)
machine # [  100.149816] whoogle-search[599]: requests.exceptions.ConnectionError: HTTPSConnectionPool(host='duckduckgo.com', port=443): Max retries exceeded with url: /bang.v255.js (Caused 
by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x7f0788e12ca0>: Failed to establish a new connection: [Errno -2] Name or service not known'))
machine # Connection to localhost (127.0.0.1) 5000 port [tcp/commplex-main] succeeded!
(finished: waiting for TCP port 5000, in 23.83 seconds)
machine: waiting for success: curl --fail --show-error --silent --location localhost:5000/
(finished: waiting for success: curl --fail --show-error --silent --location localhost:5000/, in 1.24 seconds)
(finished: run the VM test script, in 103.97 seconds)
test script finished in 104.26s
cleanup
...
```
any suggestions?
