From: "kuznetsss" <kuznetsss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Mon, 04 Mar 2024 00:15:08 +0000
Message-ID: <250020.rc1510448649@nixpkgs.nixlore.dev>
In-Reply-To: <250020.rc1510380708@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev> <250020.rc1510380708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#discussion_r1510448649
X-GitHub-Login: kuznetsss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/conan_1/package.nix b/pkgs/by-name/co/conan_1/package.nix
> @@ -0,0 +1,198 @@
> [...]
> +      });
> +    };
> +  };
> +in
> +python.pkgs.buildPythonApplication rec {
> +  pname = "conan";
> +  version = "1.63.0";
> +  format = "setuptools";

This is complicated or I'm doing something wrong.

If I just add `pyproject = true;`, I'm getting the error:

 urllib3<1.27,>=1.26.6 not satisfied by version 2.1.0
```
Checking runtime dependencies for conan-1.63.0-py3-none-any.whl
  - urllib3<1.27,>=1.26.6 not satisfied by version 2.1.0
error: builder for '/nix/store/7sq7paxrngi9fac6gkiinp4vbx2i5gs1-conan-1.63.0.drv' failed with exit code 1;
       last 10 log lines:
       > Finished creating a wheel...
       > /private/tmp/nix-build-conan-1.63.0.drv-2/source/dist /private/tmp/nix-build-conan-1.63.0.drv-2/source
       > Unpacking to: unpacked/conan-1.63.0...OK
       > Repacking wheel as ./conan-1.63.0-py3-none-any.whl...OK
       > /private/tmp/nix-build-conan-1.63.0.drv-2/source
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for conan-1.63.0-py3-none-any.whl
       >   - urllib3<1.27,>=1.26.6 not satisfied by version 2.1.0
```
Then to fix this I'm adding

 override for urllib3
```nix
      urllib3 = super.urllib3.overridePythonAttrs (old: rec {
        version = "1.26.6";
        doCheck = false;
      });
```
And it causes building from source and testing for many python packages which doesn't look right.

Could you please advise how to fix this?
