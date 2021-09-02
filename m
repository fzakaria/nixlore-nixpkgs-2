From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs profile apply hangs after some unclean shutdowns.
Date: Thu, 02 Sep 2021 13:30:33 +0000
Message-ID: <135684.c911685880@nixpkgs.nixlore.dev>
In-Reply-To: <135684@nixpkgs.nixlore.dev>
References: <135684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135684#issuecomment-911685880
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like an IPFS bug where `ipfs config profile apply` isn't cleaning up a crashed state properly. We can consider a terrible workaround like doing something like this at startup.

```
ipfs --timeout=10s profile apply ${profile} || { ipfs --timeout=10s daemon;  ipfs --timeout=10s profile apply ${profile} }
```
