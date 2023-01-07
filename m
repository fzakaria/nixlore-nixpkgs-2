From: "davidwilemski" <davidwilemski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynvml: Add patch for finding libnvidia-ml.so.1 on NixOS
Date: Sat, 07 Jan 2023 15:48:19 +0000
Message-ID: <209505.c1374521837@nixpkgs.nixlore.dev>
In-Reply-To: <209505@nixpkgs.nixlore.dev>
References: <209505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209505#issuecomment-1374521837
X-GitHub-Login: davidwilemski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by using this to override the `pynvml` package used by `atop` and successfully used the GPU monitoring functionality that I described was broken in the linked issue.

```
    // pynvml-nixpkgs is nixpkgs from this branch
    atop = pkgs.atop.overrideAttrs (finalAttrs: previousAttrs: {
      pythonPath = [ pynvml-nixpkgs.python3Packages.pynvml ];
    });
```
