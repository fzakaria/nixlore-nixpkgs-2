From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: Fix publishing graph
Date: Wed, 01 Feb 2023 11:20:19 +0000
Message-ID: <205057.c1411896902@nixpkgs.nixlore.dev>
In-Reply-To: <205057@nixpkgs.nixlore.dev>
References: <205057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205057#issuecomment-1411896902
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that this change broke Logseq Sync:
On start it asks for the password and then hangs (and sometimes unhangs and you can use logseq, but the sync is off - or you can cancel the password prompt).
The log shows
```
Error occurred in handler for 'main': [Error: Failed to create napi buffer] { code: 'Unknown' }
Error occurred in handler for 'main': [Error: Failed to create napi buffer] { code: 'Unknown' }
Error occurred in handler for 'main': [Error: cannot age decrypt: Header is invalid] { code: 'InvalidArg' }
```
Logseq version is 0.8.16 ([b5b1a46](https://github.com/logseq/logseq/commit/b5b1a46))

And if I roll back to when it wasn't an appimage the version and commit are the same and everything works (except publishing I guess), although it still shows this one error line in logs
```
Error occurred in handler for 'main': [Error: cannot age decrypt: Header is invalid] { code: 'InvalidArg' }
```

Soo creating native nodejs buffers broke or something?.
