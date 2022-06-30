From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mynewt-newt: 1.7.0 -> 1.10.0
Date: Thu, 30 Jun 2022 13:27:01 +0000
Message-ID: <178664.c1171219464@nixpkgs.nixlore.dev>
In-Reply-To: <178664@nixpkgs.nixlore.dev>
References: <178664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178664#issuecomment-1171219464
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears to be a Go problem, from what I gathered.

```
vendor/github.com/shirou/gopsutil/cpu/cpu_darwin_cgo.go:13:5: error: 'TARGET_OS_MAC' is not defined, evaluates to 0 
```

Any ideas on how to fix this? I could set `platforms = platforms.linux;` (?).

Edit: Testing `CGO_ENABLED = if stdenv.isLinux then 1 else 0;`.
