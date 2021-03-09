From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyxbe: init at 0.0.2, python3Packages.angr: init at 9.0.5739
Date: Tue, 09 Mar 2021 16:05:13 +0000
Message-ID: <112434.rc590503691@nixpkgs.nixlore.dev>
In-Reply-To: <112434.rc573530225@nixpkgs.nixlore.dev>
References: <112434@nixpkgs.nixlore.dev> <112434.rc573530225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112434#discussion_r590503691
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cle/default.nix b/pkgs/development/python-modules/cle/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  checkInputs = [
> +    nose
> +    pytestCheckHook
> +  ];
> +
> +  # Place test binaries in the right location
> +  preCheck = ''
> +    cp -r ${binaries} /build/binaries

The tests which are working with the content provided by `binaries` contains

```python
TEST_BASE = os.path.join(os.path.dirname(os.path.realpath(__file__)),
    os.path.join('..', '..', 'binaries'))
```
