From: "smaeul" <smaeul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [26.11] Build failure: python3Packages.openexr
Date: Wed, 09 Dec 2026 23:07:52 +0000
Message-ID: <599382.c7568874410@nixpkgs.nixlore.dev>
In-Reply-To: <599382@nixpkgs.nixlore.dev>
References: <599382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599382#issuecomment-7568874410
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209230752.4XyEOF1qXalHiycC6AMtRS54Cyk6DEVEOJYaUJ1pdMw@z>

`python3Packages.openexr` is only a test dependency of `pillow-jxl-plugin`, so until the fix lands, a minimal local workaround to allow building `immich` is something like:

```nix
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (finalPython: prevPython: {
      pillow-jxl-plugin = prevPython.pillow-jxl-plugin.overridePythonAttrs { 
        doCheck = false;
      };
    })
  ];
