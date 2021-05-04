From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] fetchPythonRequirements: init (fixed output pypi fetcher)
Date: Tue, 04 May 2021 07:39:47 +0000
Message-ID: <121425.c831743971@nixpkgs.nixlore.dev>
In-Reply-To: <121425@nixpkgs.nixlore.dev>
References: <121425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121425#issuecomment-831743971
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually there is more than just the pip version that could change.
Please have a look at 1026086b2fe3fc4b6207e9167f6c0369119456cc. I changed the UI to incorporate these variables to force the user to intentionally set them and prevent unaware changes.
The following arguments are added:
#### `pipVersion`
The fetcher will always first install this pip version in a venv and use this version for fetching


#### `pythonVersion`
Specify the python version to fetch packages for.
If, for example, the user calls the fetcher via `python3.pkgs.fetchPythonReq...` and later `python3` starts pointing to another python version, the following error would be thrown:
```
error: Attempt to use the fetchPythonRequirements package from python 3.9,
       while `pythonVersion = 3.8` was specified.
       Make sure to update the 'outputHash' after changing.
``` 

#### `logicVersion`
This is for future changes to the fetcher logic. Whenever we make any changes to the fetcher that could potentially change its output and are not covered by the previous arguments, we must hide the change behind this logic switch, so that if users continue to pass `logicVersion = "1"`, they should still get the same results.

With the current design, the logic version is not exposed and instead included in the attribute name. Now the fetcher is renamed to `fetchPythonRequirements_1` where 1 stands for the logic version used.

---
If any of these arguments are unset, an error is thrown that explains usage and emphasizes that these arguments should never depend on other variables.

Of course, minor version updates for python or any change in the fetcher's system dependencies could still affect the output, but I'd assume this is unlikely enough to put us on a level similar to the go or rust equivalent fetchers.
