From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libde265: 1.0.9 -> 1.0.10
Date: Sat, 28 Jan 2023 23:44:05 +0000
Message-ID: <213046.c1407513069@nixpkgs.nixlore.dev>
In-Reply-To: <213046@nixpkgs.nixlore.dev>
References: <213046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213046#issuecomment-1407513069
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can work around this by having the `rav1e` support built-in instead of as a plugin:

```
cmakeFlags = [ "-DWITH_RAV1E_PLUGIN=0" ];
```

at least on macos.

Some things I've read suggest that the real fix would be to stop cmake trying to apply compatibility version information to a `PLUGIN`, which makes macos unhappy. It looks like these lines are responsible for this https://github.com/strukturag/libheif/blob/b0bda93ab311e007cb4b7e91172825ab9572d309/libheif/plugins/CMakeLists.txt#L14-L17 but simple removal of them created other badness and I didn't dig any further.
