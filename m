From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.asyncssh: add optional-dependencies
Date: Wed, 25 Jan 2023 11:04:35 +0000
Message-ID: <212411.c1403438186@nixpkgs.nixlore.dev>
In-Reply-To: <212411@nixpkgs.nixlore.dev>
References: <212411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212411#issuecomment-1403438186
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you tell me how does this optional dependency thing work in Python?

The "base module" (sorry, I don't recall the exact terminology) only contains the core functionality. If you would like to use `asyncssh` then you would do:

```bash
$ python3 -m pip install asyncssh
```

For FIDO support one would need to mention that you want support for those features.

```bash
python3 -m pip install asyncssh[fido2]
```

This will get you `asyncssh` plus everything that is needed to have FIDO2 support. 

More details: https://peps.python.org/pep-0508/

> The build process doesn't require them to be present?

No, as they are optional (listed in e.g., `extras_require`) aka not part of `install_require`. But they could be needed for the test suite (e.g., `++ passthru.optional-dependencies.fido2`).

> Is it build with all optional dependencies?

`asyncssh` included all dependencies so far in `propagatedBuildInputs`. This means that the output includes all dependencies and had support for all features. With `optional-dependencies` present, other modules can now only pull-in the parts they need. 

> How can I disable them?

For the module itself you would simply not mention the dependencies. This is usually done if the dependency is not present.
