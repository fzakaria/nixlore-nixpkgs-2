From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: init at 3.0.2
Date: Thu, 13 Jul 2023 15:56:04 +0000
Message-ID: <243027.c1634498404@nixpkgs.nixlore.dev>
In-Reply-To: <243027@nixpkgs.nixlore.dev>
References: <243027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243027#issuecomment-1634498404
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This must be why it’s failing on Darwin but not Linux. fsevents is a Darwin-only package. It needs to be built from source (only on Darwin), but its dependencies are apparently too old for the version of nodejs in nixpkgs.

```
npm ERR! node-pre-gyp WARN Using needle for node-pre-gyp https download
npm ERR! node-pre-gyp info check checked for "/private/tmp/nix-shell.LwjqAT/source/node_modules/fsevents/lib/binding/Release/node-v108-darwin-arm64/fse.node" (not found)
npm ERR! node-pre-gyp http GET https://fsevents-binaries.s3-us-west-2.amazonaws.com/v1.2.9/fse-v1.2.9-node-v108-darwin-arm64.tar.gz
npm ERR! node-pre-gyp http 403 https://fsevents-binaries.s3-us-west-2.amazonaws.com/v1.2.9/fse-v1.2.9-node-v108-darwin-arm64.tar.gz
npm ERR! node-pre-gyp WARN Tried to download(403): https://fsevents-binaries.s3-us-west-2.amazonaws.com/v1.2.9/fse-v1.2.9-node-v108-darwin-arm64.tar.gz
npm ERR! node-pre-gyp WARN Pre-built binaries not found for fsevents@1.2.9 and node@18.16.1 (node-v108 ABI, unknown) (falling back to source compile with node-gyp)
npm ERR! node-pre-gyp http 403 status code downloading tarball https://fsevents-binaries.s3-us-west-2.amazonaws.com/v1.2.9/fse-v1.2.9-node-v108-darwin-arm64.tar.gz
```
