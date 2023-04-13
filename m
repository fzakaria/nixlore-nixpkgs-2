From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ungoogled-chromium,chromium+llvm: use versionhistory.googleapis.com over omahaproxy.appspot.com, fix various update script issues
Date: Thu, 13 Apr 2023 10:01:34 +0000
Message-ID: <225281.c1506692360@nixpkgs.nixlore.dev>
In-Reply-To: <225281@nixpkgs.nixlore.dev>
References: <225281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225281#issuecomment-1506692360
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the chromium scirpt has a problems for me:
For downloading with prefatch-nix it creates a tmpfs which is not large-enough for the file it want's to download and causes the download to crash, because it thinks there is not enough space left.

As `/run/user/1000` is a persistent tempfs, I fear there's nothing the download script can really do. For my testing I adjusted the allocation limit like so (the default is `10%`, you might need a higher absolute value depending on the memory available in your system)

```nix
services.logind.extraConfig = ''
  RuntimeDirectorySize=25%
'';
```
