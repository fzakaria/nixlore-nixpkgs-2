From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodeenv: use __noChroot to avoid permission errors
Date: Sat, 29 Apr 2023 13:55:23 +0000
Message-ID: <228696.c1528794297@nixpkgs.nixlore.dev>
In-Reply-To: <228696@nixpkgs.nixlore.dev>
References: <228696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228696#issuecomment-1528794297
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't the error:
```
/nix/store/xxx-xcode-wrapper-14.3/bin/xcodebuild: Operation not permitted
```
happen because that `xcodebuild` is a symlink to a location outside the sandbox? So it's a valid error, the derivation isn't pure as it is now.
