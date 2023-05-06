From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vaultwarden.webvault: Use default nodejs version
Date: Sat, 06 May 2023 16:58:18 +0000
Message-ID: <230341.c1537181531@nixpkgs.nixlore.dev>
In-Reply-To: <230341@nixpkgs.nixlore.dev>
References: <230341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230341#issuecomment-1537181531
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why `nixosTests.vaultwarden` tries to build `firefox-unwrapped-112.0.2` from source (which then timeouts and fails the whole test).
Pretty sure that's an unrelated failure and only due to the 3600s timeout.
`vaultwarden.webvault` build fine on `*-linux` and the tests succeeds on `x86_64-linux`.

---

`vaultwarden.webvault` on `aarch64-darwin`, however, fails due to
```
npm ERR! FileNotFoundError: [Errno 2] No such file or directory: 'xcrun'
```

I would guess the patch from https://github.com/NixOS/nixpkgs/pull/229923#discussion_r1185409918 won't work here either.
No idea how to fix that /shrug
