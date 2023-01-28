From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.redshift-connector: init at 2.0.910
Date: Sat, 28 Jan 2023 19:55:14 +0000
Message-ID: <213053.rc1089802213@nixpkgs.nixlore.dev>
In-Reply-To: <213053.patch.577fa81532e6@nixpkgs.nixlore.dev>
References: <213053@nixpkgs.nixlore.dev> <213053.patch.577fa81532e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213053#discussion_r1089802213
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redshift-connector/default.nix b/pkgs/development/python-modules/redshift-connector/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytest-mock
> +    pytestCheckHook
> +  ];
> +
> +  # integration tests require a Redshift cluster
> +  pytestFlagsArray = [ "test/unit" ];

And finally the following to fix tests on darwin:
```suggestion
  pytestFlagsArray = [ "test/unit" ];
  
  __darwinAllowLocalNetworking = true;
```
````pytb
redshift-connector-aarch64-darwin> =================================== FAILURES ===================================
redshift-connector-aarch64-darwin> __________________ test_get_listen_socket_chooses_free_socket __________________
redshift-connector-aarch64-darwin> 
redshift-connector-aarch64-darwin>     def test_get_listen_socket_chooses_free_socket():
redshift-connector-aarch64-darwin>         bacp: BrowserAzureCredentialsProvider = make_valid_browser_azure_credential_provider()
redshift-connector-aarch64-darwin>         ports: typing.Set[int] = set()
redshift-connector-aarch64-darwin>         sockets: typing.List["socket.socket"] = []
redshift-connector-aarch64-darwin>     
redshift-connector-aarch64-darwin>         for _ in range(5):  # open up 10 listen sockets
redshift-connector-aarch64-darwin> >           _socket: "socket.socket" = bacp.get_listen_socket()
redshift-connector-aarch64-darwin> 
redshift-connector-aarch64-darwin> test/unit/plugin/test_browser_azure_credentials_provider.py:129: 
redshift-connector-aarch64-darwin> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 
redshift-connector-aarch64-darwin> 
redshift-connector-aarch64-darwin> self = <redshift_connector.plugin.browser_azure_credentials_provider.BrowserAzureCredentialsProvider object at 0x1038bb460>
redshift-connector-aarch64-darwin> 
redshift-connector-aarch64-darwin>     def get_listen_socket(self: "BrowserAzureCredentialsProvider") -> socket.socket:
redshift-connector-aarch64-darwin>         s: socket.socket = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
redshift-connector-aarch64-darwin> >       s.bind(("127.0.0.1", 0))  # bind to any free port
redshift-connector-aarch64-darwin> E       PermissionError: [Errno 1] Operation not permitted
redshift-connector-aarch64-darwin> 
redshift-connector-aarch64-darwin> redshift_connector/plugin/browser_azure_credentials_provider.py:37: PermissionError
