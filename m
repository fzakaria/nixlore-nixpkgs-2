From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.stanza: init 1.3.0
Date: Sat, 30 Oct 2021 14:01:53 +0000
Message-ID: <143679.rc739657630@nixpkgs.nixlore.dev>
In-Reply-To: <143679.rc739362454@nixpkgs.nixlore.dev>
References: <143679@nixpkgs.nixlore.dev> <143679.rc739362454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143679#discussion_r739657630
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    protobuf
> +    requests
> +    six
> +    pytorch
> +    tqdm
> +  ];
> +
> +  doCheck = false;

To run the tests, a shell script is called in `stanza`. But this is being changed to a python script in the next release (see [Issue 820](https://github.com/stanfordnlp/stanza/pull/820). Should I wait until then?

And please explain to me under which circumstances `doCheck = false;` is allowed, since I am not understanding how to run the tests correctly. Right now the error I get while running tests goes as the following (stemming from the shell script:
```
requests.exceptions.ConnectionError: HTTPSConnectionPool(host='raw.githubusercontent.com', port=443): Max retries exceeded with url: /stanfordnlp/stanza-resources/main/resources_1.3.0.json (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x7fffa2c5a790>: Failed to establish a new connection: [Errno -2] Name or service not known'))
```
I did fix up the rest of your comments and changed it to `fetchFromGitHub` as source. Will push later on.
