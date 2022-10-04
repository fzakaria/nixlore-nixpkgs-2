From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] configure widevine for qutebrowser
Date: Tue, 04 Oct 2022 22:56:44 +0000
Message-ID: <194479.c1267693281@nixpkgs.nixlore.dev>
In-Reply-To: <194479@nixpkgs.nixlore.dev>
References: <194479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194479#issuecomment-1267693281
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In other words: do I really need to update the platforms of qutebrowser to x84_64-linux (when enableWideVine is true)?

Nothing stops you from writing 
```
  platforms = if enableWideVine
                then [ "x86_64-linux" ]
                else backendPackage.meta.platforms
```
